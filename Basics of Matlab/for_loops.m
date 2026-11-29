%%Define the vectors x and y. Thereafter, write matx expression for xz=x+y.
%%data of z needs to be stored corresponding (x,y) coordinates
 
x=-5:1:5;
y=-5:1:5;

for i=1:length(x) %numel=length
    for j=1:numel(y)
        z(i,j)=x(i)+y(j);
    end
end
