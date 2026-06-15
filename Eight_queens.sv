class eight_queen;
	rand logic [0:7]ch[0:7];
	rand int q[8];
	constraint chessboard{
		foreach(ch[i])
		foreach(ch[i][j]){
			if (i%2 == 0){
			(j%2) == 0 -> ch[i][j] == 1'b0;		
			(j%2) == 1 -> ch[i][j] == 1'b1;
			}
			if (i%2 == 1){	
			(j%2) == 0 -> ch[i][j] == 1'b1;		
			(j%2) == 1 -> ch[i][j] == 1'b0;
			}
		}
		}
	constraint queens{
		unique {q};		

		foreach(q[i]){
			q[i] inside {[0:7]};
			
			(i>0) ->{q[i] != (q[0] - i);
				  q[i] != (q[0] + i);	
				 }
			(i>1) ->{q[i] != (q[1] - (i-1));
				  q[i] != (q[1] + (i-1));	
				 }
			(i>2) ->{q[i] != (q[2] - (i-2));
				  q[i] != (q[2] + (i-2));	
				 }
			(i>3) ->{q[i] != (q[3] - (i-3));
				  q[i] != (q[3] + (i-3));	
				 }
			(i>4) ->{q[i] != (q[4] - (i-4));
				  q[i] != (q[4] + (i-4));	
				 }
			(i>5) ->{q[i] != (q[5] - (i-5));
				  q[i] != (q[5] + (i-5));	
				 }	
			(i>6) ->{q[i] != (q[6] - (i-6));
				  q[i] != (q[6] + (i-6));	
				 }
		}
		}

	function void post_randomize();
		foreach(ch[i])
			ch[i][q[i]] = 1'bx;
	endfunction
endclass

module top;
	eight_queen eq;
	
	initial begin
		eq = new();
		for(int sol=1;sol<=8;sol++) begin
		assert(eq.randomize());	
		$display("*********solution %0d*********",sol);
		foreach(eq.ch[i]) begin	
			foreach(eq.ch[i][j]) begin
				$write("%b ",eq.ch[i][j]);	
			end
			$display();
		end	
		end
	end
endmodule
