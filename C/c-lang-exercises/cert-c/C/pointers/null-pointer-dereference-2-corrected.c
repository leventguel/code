static unsigned int
tun_chr_poll(struct file *file, poll_table *wait)
{
  /* here are the offending parts with pointers
   * however neither tfile is not used directly anwhere else in the function body
   * if tfile were itself to be a null pointer then the function __tun_get() should handle it
   * This compliant solution eliminates the null pointer deference by initializing sk to tun->sk 
   * following the null pointer check
   */
  
  struct tun_file *tfile = file->private_data;
  struct tun_struct *tun = __tun_get(tfile);
  struct sock *sk; 
  
  unsigned int mask = 0;
  
  if (!tun)
    return POLLERR;
  
  sk = tun->sk;
  
  DBG(KERN_INFO "%s: tun_chr_poll\n", tun->dev->name);
  
  poll_wait(file, &tun->socket.wait, wait);
  
  if (!skb_queue_empty(&tun->readq))
    mask |= POLLIN | POLLRDNORM;
  
  if (sock_writeable(sk) ||
      (!test_and_set_bit(SOCK_ASYNC_NOSPACE, &sk->sk_socket->flags)
       &&
       sock_writeable(sk)))
    mask |= POLLOUT | POLLWRNORM;
  
  if (tun->dev->reg_state != NETREG_REGISTERED)
    mask = POLLERR;
  
  tun_put(tun);
  return mask;
}

/*
 * This noncompliant code example is from a version of drivers/net/tun.c and affects Linux
 * Kernel 2.6.30 [Goodin 2009]
 */
