function updateSurface(s,d)
%     s_before_X = get(s,'XData');
%     s_before_Y = get(s,'YData');
%     s.XData = [s_before_X d(1)];
%     s.YData = [s_before_Y d(2)];
  s.CData(d(1)) = d(2);
%   set(s,'YData', get(s,'YData',d(2),'XData',d(1));
  drawnow('limitrate')
end

