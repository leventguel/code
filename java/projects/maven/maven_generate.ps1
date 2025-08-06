# mvn-create-simple.ps1

param(
    [string]$ProjectName = "default_project",
    [string]$GroupId = "default_group",
    [string]$TopLevelDir = ".",
    [switch]$BuildProject,
    [switch]$CreateFatJar  # Add a switch for fat JAR creation
)

# Navigate to the top-level directory
Set-Location -Path $TopLevelDir

# Create the Maven project
mvn archetype:generate `
    -DartifactId=$ProjectName `
    -DgroupId=$GroupId `
    -DarchetypeArtifactId=maven-archetype-quickstart `
    -DinteractiveMode=false

# Path to the created project directory
$ProjectPath = Join-Path -Path $TopLevelDir -ChildPath $ProjectName

if ($BuildProject) {
    # Add Maven Shade Plugin to pom.xml if CreateFatJar switch is provided
    if ($CreateFatJar) {
        $ShadePlugin = @"
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-shade-plugin</artifactId>
            <version>3.4.1</version>
            <executions>
                <execution>
                    <phase>package</phase>
                    <goals>
                        <goal>shade</goal>
                    </goals>
                    <configuration>
                        <minimizeJar>true</minimizeJar>
                    </configuration>
                </execution>
            </executions>
        </plugin>
"@

        # Update pom.xml with Maven Shade Plugin
        $PomFile = Join-Path -Path $ProjectPath -ChildPath "pom.xml"
        (Get-Content $PomFile) -replace "</build>", "<plugins>$ShadePlugin</plugins></build>" | Set-Content $PomFile
    }

    # Run Maven package command
    mvn -f "$ProjectPath\pom.xml" clean package
}