"""Upper bound the logarithmic first moments; Decimal errors are rounded outward."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F

getcontext().prec=65


def ln(value):
    return (D(value.numerator)/D(value.denominator)).ln()


def tail(beta):
    ans=D(2)**-198
    for d in range(3,200):
        lo=F(2,d+2)
        hi=min(beta,F(2,d+1))
        if hi>lo:
            ans+=D(2)**-d*ln(hi/lo)
    return ans+D('1e-58')


def fixed(beta,theta=D('.5001')):
    return 1-4*tail(F(1,2))-theta*ln(F(4,3))-2*theta*ln(F(3,2))-17*tail(beta)-D('1e-56')


def varying(delta,beta):
    theta=D('.502')
    v=D(delta.numerator)/D(delta.denominator)
    return (1-4*tail(F(1,2))-2*ln(1+delta)-theta*ln(F(4,3)/(1+delta))
            -2*theta*ln(F(3,2))-4*v/(1-v)
            -17*(tail(beta)+tail(F(31,10)*delta))-D('1e-55'))


if __name__=='__main__':
    for B,bound in [(F(1,3),D('.11')),(F(4,11),D('.02')),(F(37,100),D('.002'))]:
        margin=fixed(B)
        assert margin>bound
        print('fixed',B,'margin',format(margin,'.9f'),'endpoint exponent',B/2)
    for delta,B,bound in [(F(1,100),F(7,20),D('.003')),
                          (F(1,50),F(3,10),D('.05')),
                          (F(3,100),F(7,25),D('.025'))]:
        margin=varying(delta,B)
        assert margin>bound
        print('varying',delta,B,'matrix-pair margin',format(margin,'.9f'),
              'count exponent',(1+delta)/(2+delta),'endpoint prime exponent',B/(2+delta))


def cofactor_average(delta, beta):
    """Lower pair density after averaging over complementary cofactor moduli."""
    theta = D('.5001')
    two_digit_end = (2 + delta) / 3
    signed_start = (1 + delta) / 2
    tail_loss = (2 * ln((1 + delta) / (1 + delta / 2))
                 + 2 * theta * ln(1 + delta / 2))
    return (1 - 4 * tail(F(1, 2)) - ln(1 + delta)
            - theta * ln(two_digit_end / signed_start)
            - 2 * theta * ln(1 / two_digit_end) - tail_loss
            - 17 * (tail(beta) + tail(F(11, 10) * delta)) - D('1e-54'))


if __name__ == '__main__':
    for delta, beta, lower in [(F(1,50),F(7,20),D('.02')),
                               (F(1,20),F(1,3),D('.02')),
                               (F(1,10),F(3,10),D('.004')),
                               (F(3,25),F(7,25),D('.004')),
                               (F(7,50),F(1,4),D('.003'))]:
        margin = cofactor_average(delta, beta)
        assert margin > lower, (delta, beta, margin)
        print('cofactor average', delta, beta, 'margin', format(margin,'.9f'),
              'count exponent', (1 + delta)/(2 + delta), 'cutoff', beta/(2 + delta))
