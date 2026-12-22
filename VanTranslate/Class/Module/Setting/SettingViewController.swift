//
//  SettingViewController.swift
//  VanTranslate
//
//  Created by Mac on 2026/12/22.
//

import SnapKit
import UIKit

final class SettingViewController: BaseViewController {

    override func setupUI() {
        title = "Settings"

        let (_, stack) = makeScrollStack()

        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "-"
        let card = CardView()
        let titleLabel = UILabel(text: "Version", font: .medium(16))
        let valueLabel = UILabel(text: version, font: .regular(16), color: .textSecondary)
        let row = UIStackView(axis: .horizontal, arrangedSubviews: [titleLabel, UIView(), valueLabel])
        card.addSubview(row)
        row.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: Spacing.l, left: Spacing.xl, bottom: Spacing.l, right: Spacing.xl))
        }

        stack.addArrangedSubview(card)
    }
}
