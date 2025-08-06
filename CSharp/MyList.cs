using System;

namespace ListThingie
{
	public class MyList
	{
		private const int MaxLength = 1000;
		private int[] data;

		public int Count { get; }

		public MyList()
		{
			data = new int[MaxLength];
			Count = 0;
		}

		public void Add(int item) {}
		public int Get(int index) {}
		public bool Remove(int item) {}
		public void Clear() {}

	}

	public class Program
	{
		public static void Main(string[] args)
		{
			MyList list1 = new List();
			MyList list2 = new List();

			list1.Add(1);
			list1.Add(2);

			Console.WriteLine("List 2 is still empty " + list2.Count + " items!");
		}
	}
}