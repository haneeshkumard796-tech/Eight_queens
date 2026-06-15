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
	constraint queens_valid_columns{
		foreach(q[i]) 
			q[i] inside {[0:7]};		
	}

	constraint queens_unique_colums{
		unique {q};
	}

	constraint queens_diagonal_attack_prevention{
		foreach(q[i])
			foreach(q[j]) {
				(i>j) -> {
					(q[i] - q[j]) != (i-j);
					(q[i] - q[j]) != (j-i);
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
