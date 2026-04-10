%% SIMPLIFIED STUDENT PERFORMANCE SYSTEM
%% Sirf Fuzzy Logic (Neural Network optional)

clear all;
close all;
clc;

disp('========================================');
disp('STUDENT PERFORMANCE PREDICTION SYSTEM');
disp('========================================');

%% Create Fuzzy System
fis = mamfis('Name', 'StudentPerformance');

%% Input 1: Attendance
fis = addInput(fis, [0 100], 'Name', 'Attendance');
fis = addMF(fis, 'Attendance', 'trimf', [0 0 50], 'Name', 'Low');
fis = addMF(fis, 'Attendance', 'trimf', [25 50 75], 'Name', 'Medium');
fis = addMF(fis, 'Attendance', 'trimf', [50 100 100], 'Name', 'High');

%% Input 2: Assignment Marks
fis = addInput(fis, [0 100], 'Name', 'Assignment');
fis = addMF(fis, 'Assignment', 'trimf', [0 0 50], 'Name', 'Low');
fis = addMF(fis, 'Assignment', 'trimf', [25 50 75], 'Name', 'Medium');
fis = addMF(fis, 'Assignment', 'trimf', [50 100 100], 'Name', 'High');

%% Input 3: Test Marks
fis = addInput(fis, [0 100], 'Name', 'TestMarks');
fis = addMF(fis, 'TestMarks', 'trimf', [0 0 50], 'Name', 'Low');
fis = addMF(fis, 'TestMarks', 'trimf', [25 50 75], 'Name', 'Medium');
fis = addMF(fis, 'TestMarks', 'trimf', [50 100 100], 'Name', 'High');

%% Output: Performance Score
fis = addOutput(fis, [0 100], 'Name', 'Performance');
fis = addMF(fis, 'Performance', 'trimf', [0 0 40], 'Name', 'Poor');
fis = addMF(fis, 'Performance', 'trimf', [30 50 70], 'Name', 'Average');
fis = addMF(fis, 'Performance', 'trimf', [60 100 100], 'Name', 'Good');

%% Rules (6 rules minimum)
rule1 = "if Attendance is Low and Assignment is Low and TestMarks is Low then Performance is Poor";
rule2 = "if Attendance is High and Assignment is High and TestMarks is High then Performance is Good";
rule3 = "if Attendance is Medium and Assignment is Medium and TestMarks is Medium then Performance is Average";
rule4 = "if Attendance is Low and Assignment is High and TestMarks is High then Performance is Average";
rule5 = "if Attendance is High and Assignment is Low and TestMarks is Low then Performance is Poor";
rule6 = "if Attendance is Medium and Assignment is High and TestMarks is High then Performance is Good";

fis = addRule(fis, [rule1 rule2 rule3 rule4 rule5 rule6]);

disp(['✅ Fuzzy Rules Created: ' num2str(length(fis.Rules))]);

%% Plot Membership Functions
figure('Name', 'Membership Functions');

subplot(2,2,1);
plotmf(fis, 'input', 1);
title('Attendance');
grid on;

subplot(2,2,2);
plotmf(fis, 'input', 2);
title('Assignment Marks');
grid on;

subplot(2,2,3);
plotmf(fis, 'input', 3);
title('Test Marks');
grid on;

subplot(2,2,4);
plotmf(fis, 'output', 1);
title('Performance Level');
grid on;

%% Test the System
disp(' ');
disp('=== TEST RESULTS ===');
disp('--------------------------------------------------');
disp('| Att | Assign | Test | Score | Performance |');
disp('--------------------------------------------------');

test_data = [
    90, 85, 88;   % Good student
    95, 92, 90;   % Excellent
    50, 55, 52;   % Average
    30, 25, 20;   % Poor
    85, 45, 40;   % High attendance, low marks
    40, 85, 80;   % Low attendance, high marks
    70, 70, 70;   % All medium
    100, 100, 100; % Perfect
    0, 0, 0;      % Worst
];

for i = 1:size(test_data, 1)
    att = test_data(i,1);
    assign = test_data(i,2);
    test = test_data(i,3);
    
    score = evalfis(fis, [att, assign, test]);
    
    if score < 40
        level = 'Poor';
    elseif score < 65
        level = 'Average';
    else
        level = 'Good';
    end
    
    fprintf('| %3d |  %3d  | %3d  | %5.1f | %-9s |\n', att, assign, test, score, level);
end
disp('--------------------------------------------------');

%% 3D Surface View
figure('Name', 'Surface View (Attendance vs Assignment)');
[X, Y] = meshgrid(0:10:100, 0:10:100);
Z = zeros(size(X));

for i = 1:size(X,1)
    for j = 1:size(X,2)
        Z(i,j) = evalfis(fis, [X(i,j), Y(i,j), 70]);
    end
end

surf(X, Y, Z);
xlabel('Attendance (%)');
ylabel('Assignment Marks (%)');
zlabel('Performance Score');
title('Performance when Test Marks = 70%');
colorbar;
colormap('jet');

%% Rule Viewer
disp(' ');
disp('=== TO SEE RULE VIEWER ===');
disp('Type in command window: ruleview(fis)');

%% Save
writeFIS(fis, 'student_performance.fis');
disp(' ');
disp('✅ File saved: student_performance.fis');
disp('✅ Assignment Complete!');