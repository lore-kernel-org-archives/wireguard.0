Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C01606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=DbPDc7Ff
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 2b680921;
	Sat, 19 Dec 2026 08:59:43 +0000 (UTC)
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazolkn19013076.outbound.protection.outlook.com
 [52.103.46.76])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id ea6c515c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Tue, 24 Nov 2026 11:59:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fQ5QTUYgC9PPKPUOct9PfFEKwOE77YKVUUb8gw5pVkH/2N/IaURUX0R93gZJ7p8HZydvgnf/WNnL0ON2U1ERs72JqZYzE+8DNke21cc0Wtcq0584uw35lhlzqBNeaoh6BRWJ4Z7bBmmv/y3h2lid2UdhrlbgH6SWoZcrBccMiSP7vn5dkAnkkPD8VItOl7YXR7cXj77YFZPGYxWakPDx5SagLCJcJ9yXe8l7YbbtHzXEt9ppdXL59unCCegql9izQqL1aHMSbu3rq1l01MnB3QysMu9u1wmwUzMY4OI/OXijs2Ja7knfEgHV0pBhQqFBhKyCVpSgfG1EeKrbyTtjNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nCreNXvFBTHlzYFplgdTIBhFre2A895Dk/XPsOCZG8M=;
 b=j6B9Ph7+qRdaBI18UowUsI2fHjPwBkDV7LIMBAORAQKR1Pu/6jmhU+g+5zMU6rlGClOgNhvOESMoLBSGfvgVrDtiFt/7hCfrhoKSI6l5qXdeqUgQVFCAAxoEisWeSVaW/64bnNqYyLzv8LVwnG5dtKSFEThkrc4MQR1cWCfnngPnfYQBASPKOt3/Y+yMggmEyyoyrjB67co67PpS7bVkkUrhgREZR5hJyjX8RvSUUxcR/EYWDAOIoGee6n7edwuWG6F2LyoNOKXjbMmKNuOPV9WxnARo5u9zoaXeNO9Iip66PUrHpGcbBkWiw1zaqB4CVVHKJiSLcSPPteC9qG947Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nCreNXvFBTHlzYFplgdTIBhFre2A895Dk/XPsOCZG8M=;
 b=DbPDc7Ffm5V5UkoN2StJ9j7icZ+UFzT6SmmqHxVl8dv1rq6lualdzsHzy2yprjlFghGBwH6c7/rl/MI8NaE4+cJ8Lq9wPyM0av+FGZv2HBB430ugRM1UQt1ZolNlTutqXA3wYWLoHMSO7Vbt9wLe9h6jmRhRc0efVniGM5jV4b8FTDc0JjFJNXiGUPwJDhp8b/jdlWl7E2WzYGQKj/1YuTlM5oWd6zT5mkASlKoIdDJNdeh4qrXF/SPKvWs83jJr6yqZmlil0Xx0b089eAeriBUmUwILptDQ6eWP+jme8xSIXVwRF36Mvpr0S/AkK0O05KyXoRBh+ggxSQb6AVh5Bw==
Received: from AMBP190MB2677.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:735::19)
 by DB9P190MB1323.EURP190.PROD.OUTLOOK.COM (2603:10a6:10:22a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Tue, 24 Nov
 2026 11:59:45 +0000
Received: from AMBP190MB2677.EURP190.PROD.OUTLOOK.COM
 ([fe80::aa3e:c5a9:cecd:5e2b]) by AMBP190MB2677.EURP190.PROD.OUTLOOK.COM
 ([fe80::aa3e:c5a9:cecd:5e2b%4]) with mapi id 15.21.0639.012; Tue, 24 Nov 2026
 11:59:45 +0000
Message-ID: <AMBP190MB2677E0D5305710DDABA25C4AB2442@AMBP190MB2677.EURP190.PROD.OUTLOOK.COM>
Date: Tue, 24 Nov 2026 13:59:42 +0200
User-Agent: Mozilla Thunderbird
To: wireguard@lists.zx2c4.com
Content-Language: en-US
From: Ercolino de Spiacico <bellocarico@hotmail.com>
Subject: Target added despite connection failed - Windows
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: JN3P275CA0154.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:cd::8)
 To AMBP190MB2677.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:735::19)
X-Microsoft-Original-Message-ID: <0b74a0da-fdfc-44b0-91ef-74f3e1b494e8@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBP190MB2677:EE_|DB9P190MB1323:EE_
X-MS-Office365-Filtering-Correlation-Id: 35c53679-be6e-4fdf-d683-08df4a226e23
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|24071999003|37011999003|25031999004|15080799012|20031999006|4140399003|25010399006|24021099003|8060799015|23021999003|19110799012|20110799003|6090799003|5072599009|39105399006|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?cHVYcW9OQmZMdEtlQ1Bpb3lvUmlWbUVrS2Rta1ZqM3g3ZTNVdVF6eUlnaHdm?=
 =?utf-8?B?Z1h5UVBQNi9zYVIzYVZ6MXhFSmtRZXlYL0dMWGZYSDl1UzZvQlFLYjQ2M1VL?=
 =?utf-8?B?cTV6ZEl5VWVtay9JdFpWdTRkMGtjeVZITlJZUDE0ZkZXMlhUdnFLSHNiL2lG?=
 =?utf-8?B?RnM3MjRlcDBacUJseGRhQloybEY2ZTdPdlpKNW5tcTJucFlTM0hVbjhacjA3?=
 =?utf-8?B?Q3M1YnA0VjcxS2ZWMVVacTJ3bWN3eHp2R2JRUHEyRWxCeDNLK1BKSE5Oc0dv?=
 =?utf-8?B?QUxjbTlab0hqdTI2Y3lrMWFYaUJVUmFUaFJ5TlJiT2dhWXNNc2RLMVlpdW01?=
 =?utf-8?B?bnpsWXNmbTRwbjc2NWRRejVEMmRmV2tjZmZqb2JmUDhYbFZMbjJscldZeXpm?=
 =?utf-8?B?RW1RZkdXMHpiT0FLd0hNRW5jZklJN2JKV21FWFArRUZjZVlLa2g1dEcyWXFJ?=
 =?utf-8?B?THNQdnpUVzVpcUZ1Vi9HTVNPRXZFTW1OMnd6QzEycDVXY3NtT2p4Z2E4Zng5?=
 =?utf-8?B?LzBKdGIyS2JUaUx6cVExMnN2aHpZRXhjNTJEZ2M0dytKWHBOc2F6SkpDWWRW?=
 =?utf-8?B?T254V3k0Y2N2Rmgwb0o2NG5wWGFUamMxQ1ZoenphVkFtNWYvTGw1NDd5ckcx?=
 =?utf-8?B?WjhYNjNvL213cHhyNGF3WUNrZ2pZZFFnaXJqTmxmUFVSWTNYQ0hBQ0I5cU1x?=
 =?utf-8?B?aGE3WEdrWDZuU0V3T2I1Uk5peG5VM3BNbFFZNmp1YVg3MWxuRU0zUUs4MjVk?=
 =?utf-8?B?blFTZnIrQVAvNmduMWZ0d3pRRW5LUzYyUCtVVStWU3ZOZjJSQUZlK1dwTzFG?=
 =?utf-8?B?NWQyUy9nS2tDK05VaFNKRDRoVzYyb0txcFdaUVhzd3BSNVNKMkZ6cloxbUFn?=
 =?utf-8?B?ZnBHbmNVQlF0VlJRdGRnY1VBdzNNQitZcHdhU2FOUlVrY3N6V3MzM1I5R3l6?=
 =?utf-8?B?QnpFRVJOLzY2MktpcGVUNkw0S2ZnbmpZNU1PMWFxWngrSVQrVHdrekdCRUhG?=
 =?utf-8?B?NDkyUnRxejZ5R1pFZ3pLR1p3bzVvcnNGcHh5Z0lyZ0xjK3JFS2hYSkxKM3cv?=
 =?utf-8?B?SkovS1Q3S0hVc25jMC94SFpKRE9RdzduNFFnK0VmY1JuRmdKK3Q2MU1veE5Y?=
 =?utf-8?B?ZnpHRHhoQk5kK0dKK1dTTXJPTzVsTzIrUTRKYnJpd3JveWYxb2s0Sy9maFdI?=
 =?utf-8?B?bGdOV3BhZS9lV0RJMVFFTU5Da3duOE9SRHBrWU1qTTNWVWpZdlRoS3FzVE5B?=
 =?utf-8?B?Zk0vSWJrclBoV1Q3b1ZpOVRIRW9ncXk2eWh4SWhlSHY5UHhMQVBPZlp2dFZN?=
 =?utf-8?B?M2lQR2NLaUx6WGY5NWpaQjJvL1B5YTdQaG4xLzVMb3RUUkd6ekRQTFpBRHc2?=
 =?utf-8?B?MWk0dHlaVW1xV3NRQVVZMlZuajZodTF4cUR6S0UxMWwyTThheDZTS3ZkazhM?=
 =?utf-8?B?LzcreCtOWEhBRlk0YlV3OVZhSWw2cmhCZVp3N1JkUXc4dmZEYnNIRGUyd1Zs?=
 =?utf-8?Q?+hCqvMYsV+Vdc1clMaMKbSOt6bW?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXR3SG9wQVlwNUJObVVFVG5Fb1dWclVSZUpFbEptbFRkRHIyYmFmanA2dDA5?=
 =?utf-8?B?VzlteDRwNklmaDVJbnhXYzNEM0VCUXN2S0lJSGhKSkg2VHRIY0g1ODhhYzdT?=
 =?utf-8?B?MVFwL3RYejlMUmlaTG8yamNKZG91RXFYdHNXTXhUMDg3eHBFVkwwSXNqQTIy?=
 =?utf-8?B?ZlYrTTFka09MQTVoN1pNOEJWZXJuQWp4WWdhem92YitmdlJsTGNwd2VLTU1k?=
 =?utf-8?B?RXBiN3JQc1h4ZjIxaUt3OTE4V1hDUXNUdjZhMk1qS2lpVW1UaGd1cGY3QzVa?=
 =?utf-8?B?Qm9xNy8wWFBoQW5OUmUxbUtTODExMlliLzRMNm9LMVcrRDJPUCtrNnBoaGNT?=
 =?utf-8?B?aVRJNld6bnhTaFFOcWpvWUlJWExiNngxSzErckZoWmtaUThkQUptY1l2TTJI?=
 =?utf-8?B?bHNFUEkzL25xdHJzdWpMTG1xSnNGRFhlQmhnNkpFUDY2R29BVmx1YW5aTWlr?=
 =?utf-8?B?MU41dGVwUFhMRU1mTExRZFd5RGFFNlpSbFBRYmFIOTNGUkQ1VkQ2VEJQM0tD?=
 =?utf-8?B?SSt3MmZXS3JWb1BVSG5PRmZqZW5yOFd5ZWdLNXJFbWRlajY0UGZWRHVhbnNR?=
 =?utf-8?B?aUNhNnhMM0krQ2xPR2pSajVCSVhuUnRQZFV3QStrZnVMVXhiYzM4R0Jicmtu?=
 =?utf-8?B?eFIvSnhySlNwWlNJSGI3bDNINUZGMFRKL3ZLU3lpMFViQThocUJweERtQjlm?=
 =?utf-8?B?Q2F2UXM0SktjNllkZ0NvYXFMTi8wU2RhUFpGSGttazRtaVZ1bnBpcWNwNkk4?=
 =?utf-8?B?MlJwYVc2d2tRUTRyaW9ISmFqWjQxOVR3UFRidmhOaVcrRVcycUlxS0VqZWhR?=
 =?utf-8?B?KzZ4N3FFTHAvSlVsZzVtR3d5eWZUR29Za1ovMHZ5YnlBSHdwT3M2eHVURUVl?=
 =?utf-8?B?S0k5Y0NXcVMzNHdTWkZOQUloNEdRTEltY3pwa2RGczRXbFN4YVMrbGxKM0dk?=
 =?utf-8?B?YTNIWHhKK0pCTGJpNzJ4MjdsV2Q1Y1VRVm54bU1Hd1BqMTlOMElteVFVeWh2?=
 =?utf-8?B?UWthMDZVYVNsVUpMRUcxcDIrMWdnMzNTZzRSWU4xU3JpQVN0eHpWU2JHbFJT?=
 =?utf-8?B?VDVTTDFjM3J4VE9aYWFQRGhLVUxGeEpEeDNPa2VJa1VZOFlHa1NONldMcEJo?=
 =?utf-8?B?UExWTklQYnVFS3B0MzhyaEJId3FBZlBsenFLdm82OVN1S20ydzNLcnQ3QndQ?=
 =?utf-8?B?Ty9GU3Y4NkFUWHdqMkIyTC9lVjZ1elUrRS93WGIwbVVFemlGbkZ3akt5L3Vm?=
 =?utf-8?B?b0pXem5NUEJwMko4bEUrZmJzbTJlSUUrZzcvaHBxRC9vb1ZRSmlveDVRa01W?=
 =?utf-8?B?QmFCRDY2QnRldDRkdDNVazFuV3VueENnQ3k5MFFtT2k3bzd1Nlo2R2t2SWpx?=
 =?utf-8?B?THplVlRJa0I1ZFBocnhvU0hKN0RpMHN5TWxPdTI5cDNwQ2E3NEUrWU1XOEQ1?=
 =?utf-8?B?T0c5OE5tRWxrVTBxbndvZU1RL0dkVEVCSzVHa0N1RUh3YkhxR2svL1I5cUpQ?=
 =?utf-8?B?U2JUYXQxRzl5Zld1Q21XTWIvTSs5M0VUaVNsdmU5U2RHRVZpcjB2WmVlOWpO?=
 =?utf-8?B?bVZBakIzM0IvMzhHY3MzUnVLZStHaGVFaVgxVWpRNUJlS3pTVWs3dVlYMEY2?=
 =?utf-8?B?NFRaQmZ1Y05wQkpFM2pKeXZDR2Q5cFlzZG5MZm1lQ1U4SS8vbG9EeGwvekZU?=
 =?utf-8?B?RnZKMEZFclRrSk9MY2NVa0YrYThSeVMxNFFlaGJMeU9mYmVwSG5SRFR1YVpP?=
 =?utf-8?B?b0gwZGY1bGVGWmcybGpycVZVOFRVWSsxR0xsbC8wd2VOeDRpczRFZnBDUU1o?=
 =?utf-8?B?R2pkZFRSTUtUYzVqaDQraGRONWNVRFFiR285Y0c1WWY1RWRTbGRuYXl3NWZJ?=
 =?utf-8?Q?I8UmHU/nBKad1?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b33f1.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 35c53679-be6e-4fdf-d683-08df4a226e23
X-MS-Exchange-CrossTenant-AuthSource: AMBP190MB2677.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Nov 2026 11:59:45.1685 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P190MB1323
X-Mailman-Approved-At: Sat, 19 Dec 2026 08:59:25 +0000
X-BeenThere: wireguard@lists.zx2c4.com
X-Mailman-Version: 2.1.30rc1
Precedence: list
List-Id: Development discussion of WireGuard <wireguard.lists.zx2c4.com>
List-Archive: <http://lists.zx2c4.com/pipermail/wireguard/>
List-Post: <mailto:wireguard@lists.zx2c4.com>
List-Help: <mailto:wireguard-request@lists.zx2c4.com?subject=help>
List-Subscribe: <https://lists.zx2c4.com/mailman/listinfo/wireguard>,
 <mailto:wireguard-request@lists.zx2c4.com?subject=subscribe>
Sender: "WireGuard" <wireguard-bounces@lists.zx2c4.com>
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While investigating a potential redundancy solution, I noticed that all 
WireGuard AllowedIPs entries are installed in the Windows routing table 
as soon as the tunnel is activated, regardless of whether the 
corresponding peer is currently reachable or actively exchanging traffic.

As one of the four configured hosts is currently unreachable, I would 
prefer that its routes not be installed unless the peer is reachable and 
has successfully established a session. This would allow a broader, 
less-specific netmask to act as a redundant path without unintentionally 
routing traffic toward a peer that is offline.

In other words, it would be useful if route installation could be 
conditional on peer reachability or successful handshake, rather than 
being based solely on the statically configured AllowedIPs.
