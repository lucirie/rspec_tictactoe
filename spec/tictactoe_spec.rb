require_relative '../tictactoe'

describe Game do
  describe '#computer' do
    subject(:game) { described_class.new }
    let(:mock_table) { [[1, 2, 'O'],
                        [4, 'X', 6],
                        ['O', 8, 9]] } 

    context 'the selected slot is empty' do
      before do
        allow(Random).to receive(:rand).and_return(9)
      end

      it 'updates that slot to "O"' do
        expected_table = [[1, 2, 'O'],
                          [4, 'X', 6],
                          ['O', 8, 'O']]
        resulting_table = game.computer(mock_table)
        expect(resulting_table).to eq(expected_table)
      end
    end

    context 'the selected slot is occupied' do
      before do
        allow(Random).to receive(:rand).and_return(3, 4)
      end

      it 'recursively loops and updates empty slot' do
        expected_table = [[1, 2, 'O'],
                          ['O', 'X', 6],
                          ['O', 8, 9]]
        expect(Random).to receive(:rand).twice
        resulting_table = game.computer(mock_table)
        expect(resulting_table).to eq(expected_table)
      end
    end
  end

  describe '#human' do
    subject(:game) { described_class.new }
    let(:mock_table) { [[1, 2, 'O'],
                        [4, 'X', 6],
                        ['O', 8, 9]] } 

    context 'the selected slot is empty' do
      before do
        allow(game).to receive(:gets).and_return('9\n')
      end

      it 'updates that slot to "X"' do
        expected_table = [[1, 2, 'O'],
                          [4, 'X', 6],
                          ['O', 8, 'X']]
        resulting_table = game.human(mock_table)
        expect(resulting_table).to eq(expected_table)
      end
    end

    context 'the selected slot is occupied' do
      before do
        allow(game).to receive(:gets).and_return('3\n', '4\n')
      end

      it 'recursively loops and updates empty slot' do
        expected_table = [[1, 2, 'O'],
                          ['X', 'X', 6],
                          ['O', 8, 9]]
        expect(game).to receive(:gets).twice
        resulting_table = game.human(mock_table)
        expect(resulting_table).to eq(expected_table)
      end
    end
  end

  describe '#game_end?' do
  subject(:game) { described_class.new }
    context 'horizontal win for human player' do
      it 'prints human win message' do
        mock_table = [[1, 2, 3],
                      ['X', 'X', 'X'],
                      [7, 8, 9]]
        expect { game.game_end?(mock_table) }.to output("You win!! Horizontal Win!!\n").to_stdout
      end
    end

    context 'horizontal win for computer' do
      it 'outputs error message' do
        mock_table = [[1, 2, 3],
                      ['O', 'O', 'O'],
                      [7, 8, 9]]

        expect { game.game_end?(mock_table) }.to output("You lose.. Computer wins Horizontally.\n").to_stdout
      end
    end

    context 'vertical win for computer' do
      it 'outputs error message' do
        mock_table = [[1, 'O', 3],
                      [4, 'O', 6],
                      [7, 'O', 9]]

        expect { game.game_end?(mock_table) }.to output("You lose.. Computer wins Vertically.\n").to_stdout
      end
    end

    context 'vertical win for human player' do
      it 'outputs error message' do
        mock_table = [[1, 'X', 3],
                      [4, 'X', 6],
                      [7, 'X', 9]]

        expect { game.game_end?(mock_table) }.to output("You win!! Vertical Win!!\n").to_stdout
      end
    end

    context 'oblique win for computer' do
      it 'outputs error message' do
        mock_table = [['O', 2, 3],
                      [4, 'O', 6],
                      [7, 8, 'O']]

        expect { game.game_end?(mock_table) }.to output("You lose.. Computer wins in Oblique.\n").to_stdout
      end
    end

    context 'oblique win for human player' do
      it 'outputs error message' do
        mock_table = [['X', 2, 3],
                      [4, 'X', 6],
                      [7, 8, 'X']]

        expect { game.game_end?(mock_table) }.to output("You win!! Oblique Win!!\n").to_stdout
      end
    end
  end
end