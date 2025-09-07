
function clickerValueUpgrade(points, bought, dt)
    pointsPerClick = 1 + bought
end

function autoClickerUpgrade(points, bought, dt)
    points.value = points.value + (bought * dt)
end