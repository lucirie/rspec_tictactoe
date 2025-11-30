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
end