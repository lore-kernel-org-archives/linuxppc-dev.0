Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F8E606A33E
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 05:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBLlBYmP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KQ6YjgbD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgfY86g41z2xns;
	Fri, 04 Dec 2026 16:04:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796360652;
	cv=none; b=jZTSz6Jz2DjcmKTsZ5Mvymsh70ToorFcQERCWC5LyZxWZl2ku7T2j5jjHMZ5Xarc2wzg+skua+flFLW2f/5ZhLUrSzVUZUIqSrR4jXagyfHDSWxfQD+GRCX+NaKZBaXUQ7bsNCaSohydZ5L+nI+MCV5ZM4a6JuMEvJOfNDC8+F0griI8Kp2pDlEa/CosO4FrvZP+alLjrl7RuQza9QfDui8TKEZm1xp8tmXTDFCa9RcnhZLNSKAh3Av6fPjohsdCEwbhL39B+ZQva5x8eDUrlGjnJX32QtT6zOcjvwqRfxVX/jbwZo6CFXQUHL0rtWlYWTR2tfgIOOCVTPsMKwMwXg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796360652; c=relaxed/relaxed;
	bh=1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=BkTgBr4TVcDE7Ig6bPrRqcY41eMgqjjAZg49pO8Ag3hsecHapJ4uivQr7qEhu9ZAs1IV73jBbMR+E3LtvIRa9aIxKMX/87LyjNyfOFhzoVdrn+ZMVRPhDSTyOdvgnwCSAbrA7MvgXu4QIeJ6viIs8a9uzNF2cP54/G5bT/wiqwqDx+yUErO+b0sT65U7D53ljYszlmP5eNFm1TSTjbSA3b1iHkQnw4XT297unWmDtSQqVF8Jr4ijWYrPQOe0/8dxuM0z5wUz6WRI1YU39/nBnYqE0vfkUShF8xXoPKh4CRtlPaHjd26WompV8FRYblEOArdzHHSlvnZ+59fv7HzFKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBLlBYmP; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KQ6YjgbD; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBLlBYmP;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KQ6YjgbD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgfY80j5cz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 16:04:11 +1100 (AEDT)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kNTY2180888
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 4 Dec 2026 04:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=; b=RBLlBYmPxotYJalv
	wxLm3DQi0PgMUakuVMK9m2RbU+T05RouB1AJa03ffbl+48RoiByvusxKSnMCMsOt
	ogxEwiEkcUeTEDCeLNy8BHWma0ep9ZtZefu9qB7i4eSe7qxXNVfzHA8QGOF3Q0Xz
	RRop4zE5g3ogGuPcD8IT7d1ngV+IdPfCCO0kQZDPYaqU2tvk0us2n0opaA4quw3k
	MZXlK1GRe+Pl6GwbNdFyNanHB/vn2F7vqk0I9Tv2kv8mNYZwKLiNFCb4fJOoTDml
	ls+IImdC20hmgN6QI5cc176eKz538HoX3oEp/8xopuP8CzP75zE1g7xSlWpVbbgT
	ID8JBg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21setp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 04:16:01 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddf142187aso354213a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796357761; x=1796962561; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=;
        b=KQ6YjgbDA6+1ikVIr+KYFF9QWfAT2RjzqavvFLXzvSh5RiJkyYy9M14bb0b/u7GPpW
         ANLq+LfFJ9aPYj9UyUgXnT4InXKPhO6AFAv4OtaE0q5/hxjpS7uHmGfBT2XFhhIinI3b
         X341TXoUfeKyJAVuJma1boCryiMdmwbSq1AJ2KixHV3h8dHssi5oIXulICiFmr2pMgSW
         /0jOByi/L76z4D+4a27cC9S3d0yYuFG//LjpRst1SMLkZKzvsvGZESb/210j4u+NrwMz
         ni2XVPAgbK9rntcE1nzZQz9iMBLWw2anfJa4GOSn/5z096+Yp/v3tlHhINEJx7v0R3PE
         fZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357761; x=1796962561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=;
        b=olZN4tlODWYD39dBZ3iWNORlwF4Gny0PH50FWyZeMCf/3NLfzSVmQa4zT8OR/lgErA
         xX4KJKpCl0gvYoKjyFr7+xchwD0uvg4uGgEPWLLYcffcgSmYgLiZhGVGx/umNBSMRupm
         To7C0q7M66xlVuL5fZN06SHvOLoN557XfrDBAFNWnTsWCoOMBcUm5X2qmsjE+apFRCw/
         JQmYE/x4oKAg6usUUstiS63ign2x/6oK3e1+zCNp1l4NwyzxvHues1VNXsP4ayzj1Wcl
         BR1SGb+3fCZLFtq029GOBGAYQDrUQJny6hH33B7TqSXtnDB+MWYqpkKhDRXq51PUzAqC
         qJ4g==
X-Forwarded-Encrypted: i=1; AL+hErH4iU2I3erbag5y7uJjLTk9e4m3WDqWHutvkkQp357C/uQeqmONlYzojuBRmASoNkV8vABueOs6aW4SoLU=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/+Mbe9BFzzZZQZO/OriAnubC/1aFmeHjEadW53UerBmXHBJ3j6
	5dFdXCc6HVLGa6LvseU9XPOVRJMkNLikuK0KkeIB9XrKC28Zu+0gPLMAeoIu7meyIn/IyQ0ZXh0
	u09+p1JzmmVPyd8mf8ysw1VITZbqmbINjywz9UjCSmT6aE2CCCO/xlyfheQVARsu/4WgA
X-Gm-Gg: AZFdTZdNCd/fNK8LDyy05cfIZjrAHFhQ7DdSoxjtmksPbrXpbdwiPVT6KQA8zKqWELO
	kF2Ex21FGHGWmAQkrfRA7/QwhKptc5sWCVlFFcgb7/YoykoVPJnlzEE+F+LS6KW1FlP4fPORQFm
	AOHgnej0A8wxhmb+WpxifCZkSfBwhWv3lxL9HwVpOk4HlTJeaIdbgZF0Q/FC2OECxiCpRQGfXd3
	nkhmURtlucXfUQWC3MRBX22nvLKnUHXWTDU1BOWKFnERp3lAI1l4rXRNbrqKfF9AiPxsYB7Jta8
	duA8/nvi97hcHy7Ny8kgsmiUHXU7L1/uygmmitKRHBW0ZmqV/qBdthgbN1aAgOPGWvCeYRA4TiO
	HY7sD2SbYGIeYsRaZVaf4bPcTblCOKKUOq20n3InP5vJSQfEGCeoX0aXyUOaffztFb9oLOkslGK
	EqLW5fB9O6OZBOYA7C3wMEGKF+rQ/IMENraY7DvqhYTQ==
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr587684a91.61.1796357760890;
        Thu, 03 Dec 2026 20:16:00 -0800 (PST)
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr587669a91.61.1796357760424;
        Thu, 03 Dec 2026 20:16:00 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm641499b3a.13.2026.12.03.20.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:16:00 -0800 (PST)
Message-ID: <5e282484-9135-4d4a-a00a-2c5f44f13e36@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 12:15:54 +0800
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] cpufreq: powernv: Free the P-state reverse map on
 init failure and exit
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
        shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
 <20261203153943.1001030-3-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203153943.1001030-3-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfX2+SRSQw5TsTK
 eZJb6X1F1DJMkCzdhDB58Cp1BjjwW9DMmMvb7CnJ/hmMl+4t72lb5k3u32Olld6uZBB7EuWOW7g
 enV8uOeafeBMYa0vnjEF+Q4D5c7KHc5qGzq6YEZoZahCRadUQc3aO+0R+CAUeIASnJbI2GOyBMj
 i1YiPNMh7KYqn4N15PgEMA74OzZowjAn4Gi3EswvwbD+JiiiJSMIvyjEou6clXIxgq9kpFf7mCj
 QNZMUQQ7z4nERkm+zpdmDzopye4Jc7aAsYOp4V1/zeWhtkjGgqCSEmlO7qt6pRtY+B3agvNEtFw
 jxs9o9BCoTGfZYPJfD3DcT5JQPmOr/pjR9pbkzl5swEyBaq7srcVI+bD1uR/vhXpxWrtPJAfnsl
 euxQgAIa4/mVmqwPDaE6kD28Dk5USunxnxp7BBsaI0u0mcWjpKH41QG3SqWBjmhGi/HScPjxsoU
 x8Km5J7O2WxCD7Ln/mQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfX90PFwITWyjuD
 hTrJQQxt8BapSsb0Y5cxBZJ/8nklo3z07+f2NIfN3d733j3mV4RpF86AIPPglUi3nMFHtouUwpy
 IJg4Iy+faMed8FwsQfIEJsPYSe8ns+o=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b123e81 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=u4qEaS1aASXs1O_aDccA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: RyyY_XnIu0kMLRtBiXiG2hIQWkqEBllK
X-Proofpoint-ORIG-GUID: RyyY_XnIu0kMLRtBiXiG2hIQWkqEBllK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040016
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 11:39 PM, Haoxiang Li wrote:
> init_powernv_pstates() allocates hash entries to build the P-state
> reverse map. These entries are leaked if allocation fails partway
> through initialization, if subsequent chip initialization or cpufreq
> driver registration fails, or when the module is unloaded.
> 
> Add a helper to free the reverse map and call it on all relevant
> initialization failure paths and during module exit.
> 
> Fixes: 332f0a01f0dd ("powernv-cpufreq: Fix pstate_to_idx() to handle non-continguous pstates")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
>   drivers/cpufreq/powernv-cpufreq.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
> index 42ff23e14095..7015beec3f9d 100644
> --- a/drivers/cpufreq/powernv-cpufreq.c
> +++ b/drivers/cpufreq/powernv-cpufreq.c
> @@ -1108,6 +1108,18 @@ static inline void unregister_all_notifiers(void)
>   	unregister_reboot_notifier(&powernv_cpufreq_reboot_nb);
>   }
>   
> +static void free_pstate_revmap(void)
> +{
> +	struct pstate_idx_revmap_data *entry;
> +	struct hlist_node *tmp;
> +	unsigned int bucket;
> +
> +	hash_for_each_safe(pstate_revmap, bucket, tmp, entry, hentry) {
> +		hash_del(&entry->hentry);
> +		kfree(entry);
> +	}
> +}
> +
>   static int __init powernv_cpufreq_init(void)
>   {
>   	int rc = 0;
> @@ -1142,6 +1154,7 @@ static int __init powernv_cpufreq_init(void)
>   cleanup:
>   	clean_chip_info();
>   out:
> +	free_pstate_revmap();
>   	pr_info("Platform driver disabled. System does not support PState control\n");
>   	return rc;
>   }
> @@ -1152,6 +1165,7 @@ static void __exit powernv_cpufreq_exit(void)
>   	cpufreq_unregister_driver(&powernv_cpufreq_driver);
>   	unregister_all_notifiers();
>   	clean_chip_info();
> +	free_pstate_revmap();
>   }
>   module_exit(powernv_cpufreq_exit);
>   


-- 
Thx and BRs,
Zhongqiu Han

