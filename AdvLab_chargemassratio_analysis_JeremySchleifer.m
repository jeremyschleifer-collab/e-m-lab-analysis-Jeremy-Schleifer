Vegun = [100, 150, 200, 100, 150, 200, 100, 150, 200];
Icoil = [1, 1, 1, 1.2, 1.2, 1.2, 1.5, 1.5, 1.5];
rin = [29.5, 37. 39.5, 23.5, 30.5, 34, 18, 27.5, 29];
rout = [34, 40.5, 43.5, 26, 33, 35.5, 19.5, 29, 30];
Nturn = 150;
Rcoil = 0.140; % in meters
mu0 = 4*pi*1e-7;
rin = rin/1000;
rout = rout/1000;

Isq = Icoil.^2;
rave = 0.5.*(rin+rout);
ravesq = rave.^2;

errV = 5;
errI = 0.05;
errr = 0.002;


x = Vegun.*(125/32/mu0^2/Nturn^2);
y = Isq.*(ravesq./Rcoil^2);


emratio = x./y;
erremratio = emratio.*sqrt((errV./Vegun).^2+4*((errI./Icoil).^2+(errr./rave).^2));
erry = 2.*y.*sqrt((errr./rave).^2+(errI./Icoil).^2);
errx = x.*(errV./Vegun);

figure

hold on
errorbar(x(1:3),y(1:3),erry(1:3),erry(1:3),errx(1:3),errx(1:3),"Marker","o");
errorbar(x(4:6),y(4:6),erry(4:6),erry(4:6),errx(4:6),errx(4:6),"Marker","square");
errorbar(x(7:9),y(7:9),erry(7:9),erry(7:9),errx(7:9),errx(7:9),"Marker","diamond");

xlabel('x');
ylabel('y');

legend('I = 1.0[A]','I = 1.2[A]','I = 1.5[A]');

hold off

erremratio(8) = 0;
emratio(8) = 0;
emratioave = 1/8*sum(emratio);
errzave = 1/8*sum(erremratio);


image = "C:\Users\jerem\OneDrive\Pictures\emratiopicture.jpeg";
ds = imageDatastore(image);
data = readimage(ds,1);

bluedata = data(:,:,3);
blueparts = max(bluedata,[],1);

t = 1:length(blueparts);

