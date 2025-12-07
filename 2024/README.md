# Advent of Code 2024 & Kotlin

1. Navigate to the 2024 directory:

    ```bash
    cd Advent-of-Code/2024
    ```

2. Sync Gradle project in IntelliJ IDEA or manually elsewhere using the command line, by initializing gradle wrapper:

    ```bash
    ./gradlew build
    ```

3. Explore the challenges and solution files in their respective directories.

## Running Solutions

**Note:**
Test input files are not included in version control, so make sure to download your own inputs for each day's puzzles.

Each solution file can be run independently.

Tests are written using the [Kotest](https://kotest.io/docs/quickstart) framework. You can run them from IntelliJ or ask Gradle to help:

- To run the test for the first puzzle of day 1 (`D1P1Test.kt`):

    ```bash
    ./gradlew :test --tests 'dev.jatzuk.aoc.day01.D1P1Test'
    ```

- To run all tests for day 2 puzzles (both parts):

    ```bash
    ./gradlew :test --tests 'dev.jatzuk.aoc.day02.*'
    ```

- To run all tests in the `test` source set:

    ```bash
    ./gradlew :test
    ```
