//
//  FFRouter+.swift
//  VanTranslate
//

import UIKit

extension FFRouter {

    /// 路由跳转（完整版：参数 + 回调）
    ///
    /// - Parameters:
    ///   - routerTarget: 目标路由
    ///   - parameters: 传递的参数
    ///   - completion: 回调函数
    static func routerViewController(routerTarget: RouterTarget, with parameters: RouterParameter? = nil, completion: ((Any) -> Void)? = nil) {
        let urlString = routerTarget.path
        guard FFRouter.canRouteURL(urlString) else {
            LogError("路由未注册: \(urlString)，请确认已调用 RouterManager.registerRouteURL()")
            return
        }
        FFRouter.routeCallbackURL(urlString, withParameters: parameters?.toDictionary(), targetCallback: completion)
    }
}
