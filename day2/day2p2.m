
ord = dictionary('r',1,'v',2,'b',3,'g',4,'y',5,'o',6);
ordinv = dictionary(1,'r',2,'v',3,'b',4,'g',5,'y',6,'o');

x = input('> ','s');
y = [];

for i=1:strlength(x)
    y = [y ord(x(i))];
end

y = sort(y);

for i=1:length(y)
    x(i) = ordinv(y(i));
end


x = strcat('r',x);
L = strlength(x);


d = dictionary('r',6,'o',5,'y',4,'g',3,'b',2,'v',1);

answer = 0;

for i=1:L-1
    dist = d(x(i)) - d(x(i + 1)) + 6;
    dist = mod(dist, 6);

    if dist == 0
        dist = 6;
    end

    answer = answer + dist;
end

disp(answer);
