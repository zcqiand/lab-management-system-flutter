import 'package:lab_management_system_flutter/features/report_preview/report_template_data.dart';

/// 机构信息（M01.F01 报告头机构栏）——本地常量，非 API 域。
///
/// nextjs canonical `src/features/data-entry/org-info.ts` 逐字拷贝（2026-12-31
/// 六语化批四仓镜像波④，译名用户批 2026-12-31；zh-CN=原单例值逐字保真）：
/// 三翻译字段（orgName/registeredAddress/testingSiteAddress）per-locale；
/// 五码表面（postalCode/contactPhone/email/qualificationCertNo/updatedAt）
/// 各语逐字相同。若未来机构信息需要动态化/多租户化，必须先进 shared tsp
/// 契约再生成，不允许恢复手写端点。

/// 六语机构信息（键=UI locale 串，值集与 nextjs ORG_INFO 逐字同）。
const Map<String, OrgInfo> kOrgInfo = {
  'zh-CN': OrgInfo(
    orgName: '中国建筑检测中心',
    registeredAddress: '北京市海淀区中关村大街 1 号',
    testingSiteAddress: '北京市朝阳区望京西路 8 号',
    postalCode: '100080',
    contactPhone: '010-88880000',
    email: 'lab@xx-test.cn',
    qualificationCertNo: 'CMA L1234',
    updatedAt: '2026-09-17T00:00:00.000Z',
  ),
  'zh-TW': OrgInfo(
    orgName: '中國建築檢測中心',
    registeredAddress: '北京市海澱區中關村大街 1 號',
    testingSiteAddress: '北京市朝陽區望京西路 8 號',
    postalCode: '100080',
    contactPhone: '010-88880000',
    email: 'lab@xx-test.cn',
    qualificationCertNo: 'CMA L1234',
    updatedAt: '2026-09-17T00:00:00.000Z',
  ),
  'en': OrgInfo(
    orgName: 'China Building Testing Center',
    registeredAddress: 'No. 1 Zhongguancun Street, Haidian District, Beijing',
    testingSiteAddress:
        'No. 8 Wangjing West Street, Chaoyang District, Beijing',
    postalCode: '100080',
    contactPhone: '010-88880000',
    email: 'lab@xx-test.cn',
    qualificationCertNo: 'CMA L1234',
    updatedAt: '2026-09-17T00:00:00.000Z',
  ),
  'ja': OrgInfo(
    orgName: '中国建築検査センター',
    registeredAddress: '北京市海淀区中関村大街1号',
    testingSiteAddress: '北京市朝陽区望京西路8号',
    postalCode: '100080',
    contactPhone: '010-88880000',
    email: 'lab@xx-test.cn',
    qualificationCertNo: 'CMA L1234',
    updatedAt: '2026-09-17T00:00:00.000Z',
  ),
  'de': OrgInfo(
    orgName: 'Chinesisches Bauprüfungszentrum',
    registeredAddress: 'Zhongguancun-Straße 1, Bezirk Haidian, Peking',
    testingSiteAddress: 'Wangjing-Weststraße 8, Bezirk Chaoyang, Peking',
    postalCode: '100080',
    contactPhone: '010-88880000',
    email: 'lab@xx-test.cn',
    qualificationCertNo: 'CMA L1234',
    updatedAt: '2026-09-17T00:00:00.000Z',
  ),
  'es': OrgInfo(
    orgName: 'Centro de Inspección de Construcción de China',
    registeredAddress: 'Calle Zhongguancun n.º 1, distrito de Haidian, Pekín',
    testingSiteAddress:
        'Calle Wangjing Oeste n.º 8, distrito de Chaoyang, Pekín',
    postalCode: '100080',
    contactPhone: '010-88880000',
    email: 'lab@xx-test.cn',
    qualificationCertNo: 'CMA L1234',
    updatedAt: '2026-09-17T00:00:00.000Z',
  ),
};

/// 按语种取机构信息条目。未知键 throw StateError（fail-fast 禁兜底——ADR-0019
/// 同族；语种归一归 i18n 内核，UI locale 恒为六语枚举串）。
OrgInfo orgInfoFor(String locale) =>
    kOrgInfo[locale] ?? (throw StateError('未知语种机构信息：$locale'));
