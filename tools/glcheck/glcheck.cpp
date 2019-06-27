
#include <string>

struct TestRun {
    std::string name;
    std::string version;
    std::string wordMode;
    std::string command;
    bool fullyFunctional;
    std::string testOutput;
    std::string testErrors;
    int testExitCode;
};

const std::string k32Bit = "32bit";
const std::string k64Bit = "64bit";

void runTests(std::vector<TestRun> &runs)
{
    for (unsigned int i = 0; i < runs.size(); ++i) {
        // Run the command capturing output, errors and exit code
         
        // Store those in the run's structure

    }
}

void processTests(std::vector<TestRun> runs) 
{
    // Create a json object
    // Iterate over test results adding to the json object
    // Dump json object to disk
}

int main(int argc, char **argv) {
    // Make a list of all the tests to run.
    std::vector<TestRun> testRuns;

    TestRun opengl32;
    opengl32.name = "OpenGL";
    opengl32.version = "2.0"; // ?
    opengl32.wordMode = k32Bit;
    opengl32.command = "opengl32test";

    testRuns.push_back(opengl32);

    TestRun opengl64;
    opengl64.name = "OpenGL";
    opengl64.version = "2.0";
    opengl64.wordMode = k64Bit;
    opengl64.command = "opengl64test";

    testRuns.push_back(opengl64);
 
    TestRun gles32;
    gles32.name = "GLes";
    gles32.version = "2.0"; // ?
    gles32.wordMode = k32Bit;
    gles32.command = "opengl32test";

    testRuns.push_back(gles32);

    TestRun gles64;
    gles64.name = "GLes";
    gles64.version = "2.0";
    gles64.wordMode = k64Bit;
    gles64.command = "opengl64test";

    testRuns.push_back(gles64);
 
    TestRun vulkan32;
    vulkan32.name = "Vulkan";
    vulkan32.version = "2.0"; // ?
    vulkan32.wordMode = k32Bit;
    vulkan32.command = "vulkan32test";

    testRuns.push_back(vulkan32);

    TestRun vulkan64;
    vulkan64.name = "Vulkan";
    vulkan64.version = "2.0";
    vulkan64.wordMode = k64Bit;
    vulkan64.command = "vulkan64test";

    testRuns.push_back(vulkan64);
 
    // Run each test
    runTests(testRuns);

    // Dump results to file.
    processTests(testRuns);
}

