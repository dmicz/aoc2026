
d = dictionary('r',6,'o',5,'y',4,'g',3,'b',2,'v',1);

x = input('> ','s');
x = strcat('r',x);
L = strlength(x);
answer = 0;

for i=1:L-1
    dist = d(x(i)) - d(x(i + 1)) + 6;
    dist = mod(dist, 6);

    if dist == 0
        dist = 6;
    end

    answer = answer + dist;
end

disp(answer)
