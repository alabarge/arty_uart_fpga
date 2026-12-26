%
% write command file
%
fid = fopen('cmd_file.txt', 'wt');
fprintf(fid, 'gc.debug            = 0x00000000;\n');
%fprintf(fid, 'gc.trace            = 0x00001AB2;\n');
fprintf(fid, 'gc.trace            = 0x00000000;\n');
fprintf(fid, 'gc.feature          = 0x00000007;\n');
fprintf(fid, 'opc.opcode          = 1;\n');
fprintf(fid, 'opc.timeout         = 5000;\n');
fprintf(fid, 'opc.comport         = 1;\n');
fprintf(fid, 'daq.file            = daq_data.csv;\n');
fprintf(fid, 'daq.opcmd           = 0x00001005;\n');
fprintf(fid, 'daq.packets         = 32;\n');
fprintf(fid, 'daq.to_file         = 1;\n');
fprintf(fid, 'daq.file_type       = 2;\n');
fprintf(fid, 'daq.file_stamp      = 0;\n');
fprintf(fid, 'daq.ramp            = 0;\n');
fprintf(fid, 'daq.real            = 1;\n');
fclose(fid);
%
% execute de10_cmd
%
system('de10_cmd.exe -f cmd_file.txt');
%
% read the csv data file, skip first 12 lines
%
t = csvread('daq_data.csv', 12);
%
% plot both channels against time vector
%
figure;
x = t(1:1980,1);
ch1 = t(1:1980,2);
ch2 = t(1:1980,3);
ch3 = t(1:1980,4);
ch4 = t(1:1980,5);
ch5 = t(1:1980,6);
ch6 = t(1:1980,7);
ch7 = t(1:1980,8);
ch8 = t(1:1980,9);
plot(x, [ch1 ch2 ch3 ch4 ch5 ch6 ch7 ch8]);

