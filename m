Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A39E606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 04:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/6buP1C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfeWFDbj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgfRh5Yypz2xns;
	Fri, 04 Dec 2026 15:59:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796360368;
	cv=none; b=FOxIeLuliOKme/cx6B6b1I0D98SlGDYMAr1pFMyuRijZgo4gjKvSFMcLk7/DXPTZGedR8MqkCzvx2Dd5a+X9z4pa4D0cb/qVJIMdcl6fLVwNqXd03WKBlssZqiloIpIlOefCJaR2Mlrz05v7InTNiLgzu/4VLTpULWiNj/A8KTLJi7qDqsJ5csOe4njnUb6tFSgbk8+FiaZJSPB6b5zBiLYejnj+dwKN8Jkuvd5taSDyBvafk7nyM5OTOZnuPRLX8CUQKdwdjBx9lKpXl5cuFc5KCv8Y7r7tgziYsMeFsdlyFz19XyF03ZJpPuiy3RmRUWkMbkusbLxo5QTkHBiEmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796360368; c=relaxed/relaxed;
	bh=qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=g9IV3OYeh/TApCEGub2dEb6vEuAeLrf7wUL1tVoiKkYthRPOy349t5jGEsjSdFQjY3VOwV4qnssiM4Mq3xCmNeZVCUHc9g625vJZDfkKp4+lbVHLf0xcHOKRYwSWPMlpBMqPpWjj5MnbDdMcYIBdDnlk5Pck2rNWsAJtXshfcVBY9vmW32h3NmSkbVsVRA43cvj4SdJ1qUFeIIJQBJj2ogW0YZcYvC8yMKwIS91/IWYXpjs2fSu03VbgVacM399b1E+yPqkGrvb4sApR5oPd9xR5k16q+7NNP0TLnvQMqiWTAYoFpcTHgVXSnGI8PwH4rF6tsLluSQfV960NeFzHOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/6buP1C; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfeWFDbj; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/6buP1C;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfeWFDbj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 2627 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 15:59:26 AEDT
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgfRf6D30z2xjM
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 15:59:25 +1100 (AEDT)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40l2373060840
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 4 Dec 2026 04:15:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=; b=F/6buP1CrI3la3LV
	ac+ozpN28jCtmIiEMxsQ13YCvTYsclDpSBkukxH8NDue4ue74EBkQg9SdoIH7vzQ
	Rh3mDRlSZWmgtbJglfkzqDprCzw1MhLKlz2FSW+Xw+yoZQ8yAGagiMPEh9r1v22e
	ZbUUOXIsk/NJoCgCACZ2C5Mo/qcE8FgyVuF/FnepQ+nRh/7yGur/3TmqSA5GAol4
	fgp71zg4YxAYknW0byKtbztb4fcp9KlWr+tYKMYpD/0gmx7vO7VFS/aUU4eQgw8Q
	kUdIHHGTuXoGPybHoY5adbQo5h9yrssofUDc0XMwsnNylmKbhe55Pn0fYiwVf/LW
	gG/OEA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg251egq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 04:15:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso466513a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796357735; x=1796962535; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=;
        b=VfeWFDbjfcy8TslUbU5c5Yr4eOzUkuExCdLr1jQiPsSuJxzDugEQfQBAP5+HHR1wEk
         MxBx0cmP5Ow7oor6WvvbP+BY2c47eRMiFuyEFOB+Q/YoFNATJH4s247K1Qg1O7w+hNPd
         CrKDBg7uzM9cC7S/z/dWoX9Bw7n7i8l+IQWb8eVLmfnukOcpPjCTgTwQTcpbUIcvbtlD
         4CfsR2DUIvqXvmq+fXxoVPKPeTzelopDYV27j1s8WeRBaON9GDpkhQGIDDe2AVE04s/P
         0GxYYZxGP1Joem9phtjG3u4QH9tzMelqMrHQf9YUNP1qq9vaHvKeq0vd5wCoIb8p6K3x
         FO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357735; x=1796962535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=;
        b=qnb1XJF4zCnc2bnwwhuHUwQ59KyI+2nyFvqW8UxVZedfdviK29cJaXPM8MQiPc5C5W
         q410NHrD8kupyoY+9fkXPHoH2OYylBnzUID6/w/9W5fKEt0NOAN0uEefyTkK329b4vWb
         +3wc9cQViHbXiDcfxIyj5BOxnyL6aGpezlh2EOz/uQECX4HYKzy9d4HIj1sKbeuDwEcG
         tyW64hxvgZ6LrSWOxzkAIklcCUuM9c9tsnoSNE5sl75SmG1ueCMGBVIzNk2i2YWl6FaJ
         2APshpxmMqDAofFPvsIWS5rmlFwS4tt5Gae+Ac6+xU1sFsEgqsSlTrZP1QdNQdKrb3fj
         M1SA==
X-Forwarded-Encrypted: i=1; AL+hErGIrn65UK8gtqBy0bdrv+qO0z0w2ELsx1chAwzqVRQkfssA+M4SXq0leGsqD4pVNaKAkHWZf6aMq4pQU5U=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/u2/NsJQFCjg1nAFyleQfQXPxuxmcJIESXnHUll1UqkRP1bVXX
	bfT46jnoQPMObML/7ecvegerrIVFRp2rWzHoXd3r53blspFgrnPrMvaXRIvA/lBm+bVehu2RnW1
	tExgohTkUkskzd/PrjfSbBi81aPvFT/UoOXdo5xKgc8TpaLLQPVNPSmu3yMBsk+0s4OOJ
X-Gm-Gg: AZFdTZc09kkr8GcnmmmeZh3O5ImGu0Ey7r3zpvRzMDF0v2pcw81IpnN7YKpxomObygp
	ZqeLfubjJ0Gq7xv5GDDk1U3OSHJomcpQ563d8vs7gJkAjIS/3hB+Lcup4NtztmrZW1dK/+YdDhc
	MIszZKEtwNgBTklexrmfwMY6Q3QVn3N6DXMR4cCQInLsYtk2iBs0VhcAacjNPo7MR7YWyPHVrE9
	qv0+T6pKVyWsxdnuhOVPLyz9OyIdv2GRkWZB58JTf3bFCwsHQSp2qFq/uaMNEKEz16ES5SDhZls
	rpLRQPJO/kSRl+/bO7eXzrpvvqzs84L6P6Rgw2fkvEQotPEbEgkSu4JArATt2+BgmZuhSE1cLF2
	3/gHNbkjNLuCV4jERXm5u89itP7MsgaJkU+ZxRkTfF89+y46eFrFuxq08MhJVkDZ6SBrSoofaE/
	oJdYy8kkYmD2OtqBCcHZWXkNrKhohQqzHWuvBbMC9yrg==
X-Received: by 2002:a17:90b:3808:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b5e06a9360mr566749a91.36.1796357734732;
        Thu, 03 Dec 2026 20:15:34 -0800 (PST)
X-Received: by 2002:a17:90b:3808:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b5e06a9360mr566717a91.36.1796357734150;
        Thu, 03 Dec 2026 20:15:34 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm7415073a91.13.2026.12.03.20.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:15:33 -0800 (PST)
Message-ID: <3b694d8e-b4c7-4e88-887d-15b9b5364213@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 12:15:27 +0800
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
Subject: Re: [PATCH v2 1/2] cpufreq: powernv: Fix use-after-free in throttle
 check
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
        shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
 <20261203153943.1001030-2-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203153943.1001030-2-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfX2jSUqz2fRe0D
 1jOlXeucw4vb9S23FzFhhL7UNFDNix6FIXRAhPcOjxRHEpinocjB4k4D0COZKnA6hUK2YMwwfhm
 oZixE0LOGNkorSPXeXWcFA+3k6RDAlE=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b123e67 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=-AnA3wpcnkTWPmqygngA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: M12DJD_NyR4F13KcYV7qWt31LVsxGlcW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfX0SEyX0qkrixo
 pAkgqffvVfo/9+R0kMWD1c71/CeTLgDO2Ofl+vpMk1zIpLNEJwT24WNZbptBo09Ci9tspGQOKx8
 l3vg7gt1ZeCl+h7TSmBg1J0qfhAjVttjS6gTpW+wpffSqdnAFuy4MZT68jtgrSwKKhFaxKiQ57n
 A4TWcViDflSiBp3ni/64cMB3hg/C84djmZh1qw3QK1oXTwYj+9AB6uUFOjVz9L5ysUR6w6SZwNX
 xI2gM42btbNCpDuHPKv8+U3yEzi66/iw2E/q+kzlCbVXjB5Favrj7rprV7rTziwEEGnn053MGkb
 A9FEKGzAGf0kgaUjZ9sCOnVwDXvCjqqJoOI7EcSf7YJVZPJR0767rbx3ZFVHMbmpqnqc5xOFE03
 v9KHC0YOChkaaKR1Gdq5gcM1QUIrrrRwZroHFtWb8Aa9nAYYIR48RGVv7SIrYCDFYl0xm5MwtT3
 B8IjrcABe9R2G6HDRpg==
X-Proofpoint-GUID: M12DJD_NyR4F13KcYV7qWt31LVsxGlcW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040016
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 11:39 PM, Haoxiang Li wrote:
> powernv_cpufreq_work_fn() invokes powernv_cpufreq_throttle_check()
> through an asynchronous IPI. The callback may still be pending or
> running after cancel_work_sync() returns in clean_chip_info(), allowing
> it to access chips after they have been freed.
> 
> Make the IPI synchronous so that the throttle check completes before
> the work function returns. This ensures that cancel_work_sync() also
> waits for the IPI callback to finish before freeing chips.
> 
> Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")

Your Signed-off-by is missing, please add it.

Also, since this makes the IPI synchronous, please explain in the
changelog why waiting is safe here and what the impact is, i.e. the
extra time the work now spends waiting for the remote CPU. The work is
only queued on OCC throttle events, e.g. thermal or power cap throttle
messages and OCC reset recovery.

> ---
>   drivers/cpufreq/powernv-cpufreq.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
> index 9dee341b407e..42ff23e14095 100644
> --- a/drivers/cpufreq/powernv-cpufreq.c
> +++ b/drivers/cpufreq/powernv-cpufreq.c
> @@ -920,7 +920,7 @@ static void powernv_cpufreq_work_fn(struct work_struct *work)
>   	cpus_read_lock();
>   	cpumask_and(&mask, &chip->mask, cpu_online_mask);
>   	smp_call_function_any(&mask,
> -			      powernv_cpufreq_throttle_check, NULL, 0);
> +			      powernv_cpufreq_throttle_check, NULL, 1);
>   
>   	if (!chip->restore)
>   		goto out;


-- 
Thx and BRs,
Zhongqiu Han

