//
//  HomeViewController.swift
//  VanTranslate
//
//  Created by Mac on 2026/12/22.
//

import SnapKit
import UIKit

final class HomeViewController: BaseViewController {

    override func setupUI() {
        title = "VanTranslate"
        navigationItem.rightBarButtonItem = UIBarButtonItem(image: UIImage(systemName: "gearshape"), primaryAction: UIAction { [weak self] _ in
            self?.routerViewController(routerTarget: .setting)
        })

        let (_, stack) = makeScrollStack()

        let card = CardView()
        let titleLabel = UILabel(text: "Translate", font: .bold(22))
        let subtitleLabel = UILabel(text: "Type, speak or scan text to translate.", font: .regular(15), color: .textSecondary, lines: 0)
        let content = UIStackView(axis: .vertical, spacing: Spacing.s, arrangedSubviews: [titleLabel, subtitleLabel])
        card.addSubview(content)
        content.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(Spacing.xl)
        }

        stack.addArrangedSubview(card)
    }
}
