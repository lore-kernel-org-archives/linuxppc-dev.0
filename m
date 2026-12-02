Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21381606A323
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 04:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSbucVbS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbbgwLf3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfPtV5fvjz3cBP;
	Wed, 02 Dec 2026 15:29:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796185794;
	cv=none; b=OW+WSXySY47l61ryft2pIPICtnW91p6vbNEXTHBV2CniBGzF5fJ8NN4y++AJs1A4uq5fs7WXLKA0EsX6fuHQrtVr2eWuV6DS4lv0XuvKZ83dZVczXz1cOWhp5TGRlMxJ3ny34rUO9lDdUhZ0BYmjXnSgtQihlgeSbjYERqiqwQoM/Livq/qVFL1YkuG7aZkO668uiz97tW6k9Hg6UOLyJYLeZNtxSyEERDZm1m1WiAh95hxsFVCRpMThm1OQqrzxITPdowQkovpLnxO30tV81lIX5MI1WdYOtb9ver9tLqll64EDtHnpdGLe8KuWpWFuh2nkzAe/5iwFhPvIw2Tk3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796185794; c=relaxed/relaxed;
	bh=QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=QUxSkWv4GWZfxDqCkFnj+Er2BnY9F8161pQl7lOZBq5R5gRM3/eW4zg8oUGnBCmI7H7w/Ie3+8nrLuSbGMR69BwDh5uspfMptgW/Nv5qZIyM5oUhJ1FMObHQHKCfishxGVMxLIwARobZWt4NrVKf91vWcGaJ5wu7YPG/KoS/XoFLptXsiANqp8B9dDaTkpq8/f1r2eH4+Fi7bH6s3E3xeDkPPtEC5w5lcl1rSfXn0/+tEJbE5Kmag1vqCMzWOnvZWKwYlwYEcSilClWhXWSL6DZeV9HAc+7BJ0WrPapFQB8hcHMTNjaVtudeQG/aePk8GPhmVta6Ep3bZuoWV1Wcyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSbucVbS; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbbgwLf3; dkim-atps=neutral; spf=pass (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSbucVbS;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbbgwLf3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfPtS4YrRz3cB0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 15:29:51 +1100 (AEDT)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u5EG327211
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 2 Dec 2026 04:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=; b=XSbucVbSuEJsEoxb
	THaR5enqd+9yOxMu1caelHfea1YlgXguNOkKHiolOSyCBG0CwnSJrk0xbUCj8/DE
	EtQ17Z0BPxJm/4cgpy2/dfuIsnh/kLHHzrNlHcTDPBVouGsdSAh91hpSdWuiSlFw
	Mhv5oT6cWElz4hduBAcyD8EHy8lCd1y6t3y1PM1IOzCeI3gLR8TUNGK40IVU+qqH
	YIgWoWwwtAeocrtDPpftLjERHlYJlDz86k7YaFkOsWzdbvRabpX6bveweP06pY9G
	OVMhP+aWVocNoCbb4Bcz8HNAJGAWTDkbCxNasNG8xUTw9DREY1y/Wlkt2se8D9JC
	maYNvA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky9qq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 04:29:48 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so6139834a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 20:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796185787; x=1796790587; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=;
        b=YbbgwLf3zdoAM9fqNZUanz5cvfm3Udb7W88QA5Btl6GQmiEWPPbdVEKp0OJOiee2hO
         HST9rsTM/FhFMFqIb+SoKh8NVY65V2CzfFaO/Gn8AtrqG1LgfyYnTdSQusXvJ4cLaALu
         XgB0vUMCIKruljD+QiYkzbO4Z48P5PlYpDSUNOcG5+/tTtizzqe0Kf0sw4ys/kGfYFhH
         RA75Qy4V6lONwUyEkqUXcIVpRw953S5I8CEf5WREbLcKRRt0PuTlDYUi71uIg5fVqc+Q
         wVXRC2A7DM2O/98Afu6hHzeR4If5MECvvR/l4QhR1+N9W86BPv8bZYMUn3gRjqvFFSnU
         EUHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185787; x=1796790587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=;
        b=LVgjqxiUsnhTURSUGAyAb9SS/RZ97ve2reN9gPsrUZIHcI9VD7bsd2hb1Adu0dsifS
         Fqh5BvOoN55deFWUhf7eAMJ6K/d9R3Lz+IrlhDONJkY/CMB18CL1CQ8SzN9IS0+s7t56
         SIiEAoAvq+YlkwluBi3Ott/J/jBDkDFj4yJRF9GJB80KvmvSWw0TZDwOqORxseRQ9KMD
         VBsT0WIVghT1eYqm8gPdv1RbU7KbfgEtXCnf9JQ7Jjr9StRHSgnHhl5k4fTdzRq9D7us
         gmOuyAAX2LImGZDOZ9n6364keKUtt4WYEoOWFIHE2tvnFh/Ea3+8ng2QaiVStcRObI3L
         KO3A==
X-Forwarded-Encrypted: i=1; AL+hErFPYkPBiVXPkmzOSpYl3jbsF6Uja4pbkHbP1GCFYQn73WVCHsaaby1PJqOn0Qa4IrdJ7ZDeRAv80Apr1NE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8+Ed2E0CLj9fY1I1OJ3AAuLonb6Bwwri6UTehIh4tPRuCVNuTw
	9uWLmylqNQnvMsGOa9jVC+5Lelds0yG5c9q/Nfjd48Z7o3g9LatGSG6a1RpyxK987SGDeP1O/h6
	9C4yQbQFYzFkbC5s0AVx7S9YyPlyl5Y1Bu4bvdpABQgmkCCefBn5JUzbVorpZxboHQtRy
X-Gm-Gg: AZFdTZd6ZhE3yhjZb//W7Jb4tpdc5w8bKDc7danuvXGnDck6xQHdzLZyhZaUhHAazN2
	XWYwnou95tqV2RMsr8XeX7sMuPB1YD5q7CN1UDS9fQiJnsh6Ls7DxU6qPX+9hQkctBiy2GEUcCK
	1crjOWeJU2OjC3RgS/BhcbiHAlH+IX7VsutirZixm49501joWixqf+/VFRayWky4niwgydEJc5A
	Ezfw6kbS52x7iqx/PUUQvBpO0SGyvejH7YU8lxNUb0ExcTpoPEQ3MZglWgSRi7cEpLj5x87WqD/
	Qrh3MdL7QUof2UrlYZazXGs9Nyg5Bp0KNGVTmUnfU9gXOZAPgkU8BLXEt/tbC9fBLPCJjBYoZUW
	ncYSpJFZMVwAK+3dkgrvcQm+MaEdVL79o5r0ckt35ul4QY8ZjIPgLwZPKlh84EhHMusLSTcSkdU
	XkF8NwynuPIilm0/xrQiQkDBjuyfnO5esslqCDaWLQdu0=
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr26555696a91.9.1796185787252;
        Tue, 01 Dec 2026 20:29:47 -0800 (PST)
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr26555669a91.9.1796185786722;
        Tue, 01 Dec 2026 20:29:46 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm59683803a91.7.2026.12.01.20.29.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:29:46 -0800 (PST)
Message-ID: <d547d712-4c74-4748-910c-cee20699040d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:29:41 +0800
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
Subject: Re: [PATCH] cpufreq: powernv: Free the P-state reverse map on init
 failure and exit
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261201160733.3570549-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261201160733.3570549-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f9ebc cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Byx-y9mGAAAA:8 a=u4qEaS1aASXs1O_aDccA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX+XB1K5NilptP
 BRvQSKl4VGNrSSTw//e03AKbnWK+7Tdqjnd+R6w3s54Biz86aai+ORof3LKEfAXgtzpecbRqbah
 UAyAbwyb8RlR3eHBVEhc7FYMUcwVRo4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX7ClwIL6+bwjP
 4GKj+eFR/d7PBBJYgkD1Q+kNb8crhWWxzhjq048rEE2K0rbgUfSUQCFATn4FWUrPXAHFv6H3Lcd
 KSg3GQ11PjI9FS8jTom1XxOr0Z8BbEJ/EvRiyrvklPIG9QRhzJT+Pp+P8TxOTNsI83INKyaf6MX
 HnR6OnQ4K3iLN0nbcX/d1NJiAgLmItftpEBDJy6MExmXFgLI+lfX/M+kXYKt1sNVQVMOJosR8pf
 cDHA1UhWNERsWhjrMNcoo8V9MYLZRREaeKFsnBdf7W8WoxGx3eqsFkeT9hFWpmurjPBMNq5OXz1
 qMcdF08Mnbo0lzrVCZLpjdeRyfckRP3FnFYiwyB15nsKG+dqO6co7upHSGvOU1othQPzqnp8Bgs
 pquzndfSRgLEbArRzOkUPIZf59Mwx9+0Ekx7/aIByNls1HHheW73UFbInCprb3+HLvpPJK2WEdI
 f3VSurGKRX822QE0Kow==
X-Proofpoint-ORIG-GUID: n3C-JcaiwVYYoVuU6WOhNNRn4vUcRiwo
X-Proofpoint-GUID: n3C-JcaiwVYYoVuU6WOhNNRn4vUcRiwo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020017
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 12:07 AM, Haoxiang Li wrote:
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


The leak fix itself looks correct to me.

This is a pre-existing UAF: work_fn(powernv_cpufreq_work_fn()) sends
throttle_check() via an async IPI (wait=0), which can run after
clean_chip_info() frees chips[]. d0a72efac89d added cancel_work_sync(),
but that does not wait for the IPI, so the fix is incomplete.

It seems that this patch slightly widens it: a late IPI that races with
free_pstate_revmap() can now also touch a freed revmap entry. It might
make sense to fix the IPI issue first (maybe using wait=1, though that
needs to be checked) and put it before this patch.

Please consider if we can fix it first (maybe using wait=1, need to
check) as patch 1/2 with this patch as 2/2.


> ---
>   drivers/cpufreq/powernv-cpufreq.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
> index 9dee341b407e..b32cccd27b5c 100644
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

