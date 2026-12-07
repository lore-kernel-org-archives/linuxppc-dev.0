Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B795606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 03:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sm/JpKsO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggM3ELeY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjRfY5Ll8z2xSN;
	Mon, 07 Dec 2026 14:00:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796612405;
	cv=none; b=je9Jsj/P03JJpamNBylosIVsVoCfun5znK6MssjKI0ZFMKWRf0akfBM+WKuxsUrC+T5YdzubEqvIis3fc09waZAxtIzgaUVMyPszD7FFp31opWD4+dFS0fMr7eljGhcvduBk4K100lnwdmRZNCI0IJRuyy4qviC4yBVG7JVyPFg2rpXkXAuK0BpL58mCMCYTgISrQi41NrOe607wnWfphFbIYtsvmQXqbhc67+evessAZo6VWnas9+sQJht0QSD91IP97mzgiiXnQYBVrrI77krg9yDlPIkr9jpIKxHN3gi5gr8MoHta+OsgoJ0/bO/TcC9Eo7P4xmCpKged48F6zA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796612405; c=relaxed/relaxed;
	bh=rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=c7JZGoGbZwLnqqNTfKyICP8pNuoKIF5gzZWt38seiJS74oRdvxJc3TAdO6OFixyTaIkhN7upO4T95VMsLa9MalVAppES/8cN7DgMl0gx31c1UflcjRTRkqx1Hem+Jkdc90S78NcMhNq4M2z6Xgdet8unKgBGsRpTjanS80ZmQiI6UbAXD65faqD19uM6yKD4HH5HINDFAw9rckPmAPepQo7tccEhl35aZ8BKlTE6Lvo1nOxZO8Kg9A38WzqwoV0v24cP2y8p7I9pBGamiV8fJUrdcHkYTuPbXab8a0QJRSwxxCE5g53HJOulvCFbn7tgVHvP5pL8aHHk0d7dsxyYeA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sm/JpKsO; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggM3ELeY; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sm/JpKsO;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggM3ELeY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjRfW53czz2yCS
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 14:00:02 +1100 (AEDT)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706h8I1664875
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 7 Dec 2026 02:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=; b=Sm/JpKsOqq2fbxmi
	E1xMkbHlBOmkqdozlGvsynhTijEoF6jQVfRL7MricOYOh3HYXcfPItVuTmlQXoF2
	5ADroHT0a3PGCNfdXOBkcrcJEzIKMZXOnAHRz2+LqdBEe/atQJJ4KBrDaSobCVW6
	7ESJJXBE2enecFiQHoTaX/bBp6eNSG4YTiPGbcLJGEDTADqvqHdwPk8eVyhdfdBU
	tuvXeKWukI1+puu68v97OKmb0bEBfJGoCKj6tOQBuUGhj01ZDYkji5oPVexslhl/
	cWhGB02Wxt7gItTvDFhWYD9xSf+lQ8CCRDNgPAl/w65eKGI+BnAYF951Nr9qDSpB
	CeR/bQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtn8ap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 02:59:59 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e263eb939aso261526b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 18:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612398; x=1797217198; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=;
        b=ggM3ELeY0H04w8VHHrlV98B3zhWGi2ibyjRjc+7bFbceMTVpM/qsfalseC5LxEW4/Z
         wzIbaLSXuWly1mgUOKO/CrOaAkh4naNmzzNq4M2A4efpe4R+/SxyqEdXLc0esCPBJcsQ
         LLBBY8TVol/4YdE8J6FKLEF/vJfY+mh4IB9ByWGELMUC6/BKHGx4gl7GivH9aoKi4ds7
         g69TbCB5HbTBRotNVg3zsxfcSMm/cShn6IKqzIpVWDi29VSKeaZUSrBhGtBo2dRCcj5X
         0Dij65kCRNof7v6qqhYm2iBBW0QGiBPdTUcnfpoY9hKY8G1/x3DyKXK9mjv1Q1xPDN+U
         cTtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612398; x=1797217198;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=;
        b=fWiI5hd4UpqKPIB0dahwMZAl27zfKAyMBgjk3OUPoIgnpyaRFAsp8RcJlsn3HpFQFK
         lx3vhk6nQ7HVfe6gNp12jBnDrFxkJ9uyWnTDiob14uUaRHWYwk7MoO4PK+Zt8m9iZpv3
         sO8VIG/Fe1Nup1HsLW64hwv3n+Q3hlEnxA8PN2rwx9Ebst4HBIjepf1Yf/tOv4cN/ZFz
         IYrrnyqb6bLqPuU731HxkXN5jV/m/NczysXeHwBA27yYYsEI2gLokfMoLWPiqr8/s9Ql
         CTcS65GnyZaIaNZShcWT5uf4xf0XdRZFRxXL0g3wQJeaK1XICPmIA8p3Mt0ZvOdnVuWX
         ZneA==
X-Forwarded-Encrypted: i=1; AL+hErGX6KWoZ7GGC43sONL/xM8A6Um/HOG3yXwe4E4xV6hEFBG6T+xcp6/rZltoN1dy5c3Yh6HA5VvBmK/HInY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+YwkJ/owEaBadwjhvpioVukxHgPE+UL2tk82JQgpxWTkT7KwL2
	cu6O4sAte3VnT9O1RLKYL9z7mEWD6yQ8r+5+Rh17/M4IRGH1rg46JCEwI/BNhBO6nR49DApdv/l
	BOkwkgkyaLvVB8XxFXizO3BIhTJYpxd7hUrPbSFTtT+lJFQyC4J/ffY9zpk1W28QRcYWu
X-Gm-Gg: AZFdTZfbkinTABwTrSED8Vx6YgYVSidvokmj8Y0/QPZtItBhCY/O10HhMf8GErd2E/l
	WWP3MRZlCAvHsOGfY0KV81qpBf0/OO/hD1b0xB815gvlgFLhdeuUMlfCkvhkdudsRlHO8J/rHbx
	95oCnVPdSiM0r/twt4EejflnElYGWLUpaZc56ZVQjoSVkXOlrmfEnco62z/fxKDHHr6xc3eEJf8
	7F6Q4eFlNCzcZS979swTDFK9fkdC8pBHsWOgDB2ztTDqpqNVslUdF/DJd6tbv7zkBQhvdos1O7g
	xHjMeubL+Rk7x5CW/uQDp1hMh6zquWdRVSA66SP3QAWcb0xdo8ry96V7rg3NpCzMrs0JOCzmjwz
	P8qF9MI374Qr15VCsJp28RqxE8HfnrnoNfuNK+OeOEIYxpCnyzE2JKBZnysdq2vQEAsemoSrhgh
	y769r9idx8uxi4v+B50haLMjLFK7L0lfLJ3SLixmZbcwA=
X-Received: by 2002:a05:6a00:92a6:b0:878:34d7:6a24 with SMTP id d2e1a72fcca58-8de2dd04a1cmr8588809b3a.38.1796612398405;
        Sun, 06 Dec 2026 18:59:58 -0800 (PST)
X-Received: by 2002:a05:6a00:92a6:b0:878:34d7:6a24 with SMTP id d2e1a72fcca58-8de2dd04a1cmr8588794b3a.38.1796612397919;
        Sun, 06 Dec 2026 18:59:57 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm465226b3a.32.2026.12.06.18.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:59:57 -0800 (PST)
Message-ID: <2cc2cd54-99f3-49d9-bed7-3be37988f937@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:59:53 +0800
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
Subject: Re: [PATCH v3 2/2] cpufreq: powernv: Free the P-state reverse map on
 init failure and exit
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
 <20261205152653.2722808-3-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261205152653.2722808-3-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX6Sqi4+z5feyI
 mVAbzVFY1Co/2pGrtKAr05CLq2+XTvSEJirnqBO0OJ11YjJitRzpPSFvW7witihreVo3J4Fb1QE
 IQJw5dLTaUedKASuCDFkexy+WPFn0WKShFbU9XKzAluYehP/VxL/e6wNR7ihri8LhsZlk6tOTzH
 /C4uXvD4z1qaUieyaq0WSUfm50sB3qmFhRc2sgR4b+jAPwcYl2I8c/2c9JSeuE/shPHx3k4LFB+
 VgBHX+ad+9KAilHXwpHUr7h1K7NRPm2WmbtNGrQda9BAb05kCN4tjeL0EzZMmDhFNJaA7oCwoK5
 n2kqaOyyXybL2vH178AjotlqwnF7URPtSiygbdG1KmUKJMDPqkKcDhWHBDDUxsmtAPjnePdQ0kN
 zZACAmS22HHJW+PZuw8Ly++SLGsuJ+PHCXvJze7neMr1n+cSck6su4AgBuFWy3tCsz2TUa7FhsD
 Aar/ksugvIGrJpKTZBw==
X-Proofpoint-GUID: bhvjcQgDmSnhPZGlB5n_3g9qmw-K3q2B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfXxT+yht0jeTQ7
 H7SbzeQJ04R/63xBrR+jUDNJkJmaAZ8xdF5VUK+cvwI0Y3i4QGiRcLydjKU20HK7nErcRvC2cUa
 gEHm6XjLtRsSFbrBvIWRoAmZ4XQTDSo=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b16212f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=u4qEaS1aASXs1O_aDccA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: bhvjcQgDmSnhPZGlB5n_3g9qmw-K3q2B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070006
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/2026 11:26 PM, Haoxiang Li wrote:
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

This patch is unchanged from v2, so my Reviewed-by still applies. For
future revisions/patch, please keep the tags already given on patches 
that have not changed. Re-adding it here:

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

