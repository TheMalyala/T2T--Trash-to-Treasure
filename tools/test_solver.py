from solver import choose

def test_minimum_stops_then_distance():
    assert choose([[1000,i] for i in range(16)],2000) == [[0,1],[0,2]]

def test_no_partial_result():
    assert choose([[500,1]]*18, 9001)==[]
