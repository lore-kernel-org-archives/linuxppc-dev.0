Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3378606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 03:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiyOBzY7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHESRicj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjRpc4CY1z2xlh;
	Mon, 07 Dec 2026 14:07:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796612824;
	cv=none; b=mbnyjLBdfnji4vHBRpGyYcfrrWt7Xf6NbdQ6AGQsaUhrjceQg81M3QwDRvDXyIaL26yOcrYV5M2T9D+hXxaMQ2O01gMPKY/1IJzjoOGPB3W/kv+2D661nOdT2w3ujoYD74S2rk2gvhxwVTy1UUISL1fRJXpC55FFwIaaY6NNn0yRjCNG+buCD0Dr3b4JQPLHBUBayIVYm9S075enIbi8UZetWNH/Xj/TrDTf9uPE0TmH+FjeTPeutXd7uLwYPZvMAQVaQ66+dHpAzGag2iNt5nLPHg9TuHPDvHyECNBwsixBWTAGEp4FDhasYx//QNJtgA+szj57fGQZvdVG1YUdWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796612824; c=relaxed/relaxed;
	bh=SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=koodAl7XC7IKgf9tHvLABmgHzE1zadVhqw/VsqZ5ceW+UcKJeW0b0LiNOTwdXsuO4glXKjXlFfmezL9qTmMPRCkm1b7qlBKTLUZncfFT2bpigpLrTJOAqX0FC8qsOcHrL8HS9qBvSvcg8fG9tQbu7tDfwfzIPAM2rq77ZkDnWxudMQL7uAB9Cp84ps1k5XgTMq0nB81NFVQtvdMtTUBS/IAiGNHVJ7jyprjScUNwPQZO+MtrsvU75h4jBmkgVmN6yTS3FQe88+pMZ24omoMxqLKo8yjEKty2XqPgH7JhxWtCyefSAHd/f7I6Vhi2UZCzFXBbEIXj9pXagKgh4Psing==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiyOBzY7; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHESRicj; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiyOBzY7;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHESRicj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjRpb2V7Xz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 14:07:02 +1100 (AEDT)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706kFZ2055481
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 7 Dec 2026 03:07:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=; b=fiyOBzY7kPHamPay
	lIQ6VN94vujkdApuFEFc6/XbXN57R0sTJ6NTk8k9KMDqOxTuYgZQTV23I36wQR9N
	30Iuf+kr/ucWrMbNPkyKtearMLLEppzl9V+VOQMEeXN10Qp5W3bzbgIBhgpjCbwv
	40ObKrkF9TVdHNkcOKBChoIpOmFT2TM1PJ6k9GiKmRoo6unZfMJR6ylntihSiHL/
	MZKaha2n0T9X+3qRNkYTgmsCZKiapt3tHubFs9T+ArKfuFBXVHGY6jeruam0qX1G
	HZ71o7XLeP9/EhR8qF0YP5nbspajvAlkGOf2XHfYBpvI0qcd0lEow3cuJ1L/L94+
	M7bwrQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc58kr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:06:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2418859a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 19:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612819; x=1797217619; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=;
        b=cHESRicjM/IpuwOEnyid/gGGs0Gv55f2eeUHN/HH0SieHZw6IgBoaimVEkdxbqDyCU
         M7BvyLVKu1kcO/hJT9bQm+5TlZNhrWqUPV3W/Mwmpkrm3c88AuFvdlamJKwDFoSMdzqI
         xATL3sHaiftbRnijs39qCcIgT14gaWL5X0liaHRoyuhcvcXEmpSElkDg7nt7S08Pehq/
         x98W/hRWrRHLR8K7YUn0+bdy8WSzSpGfAWLtN0I7OjQ0bfUgsE6V/77WyR38G2QY27xT
         Xil1OclQsvzvLvMMj4V2ZwgeFIo9K4Dwk/pCz4FnGdOv0eKaTL/iHcQVxy8Eimy+zOjt
         cuTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612819; x=1797217619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=;
        b=AWPRP7GwU6Kqa6a4Ac3Ba1z48DGL+6BxsDmJ5FFgz747smjMd8Sohavek+ij4pSV/C
         YoRiAslI55YhJSaYaYx666CU6Zb4TNajuL2v0lmUfuZZe0zQCto6rNiPTGp0N4sc8gX8
         bs32HLWc+4cAa6G1RRD4asIwdAlZKzcdxvMtFS2SzvRlSsf6Zm8Wcg5mgoE7cJRP9hgj
         KgwfRxFJzn3RdqcRzkRDZ2CY9D1IqIy+j9vwC+WsC6ey6Qb5GnVNnmLL6boLSodky7Bl
         mwh53u2qj1rnASiy71gUvkpM1NSEijebBPlpw9HbKJILdLhA/ZA9CVffUgVQE3ZuSSSZ
         OQJA==
X-Forwarded-Encrypted: i=1; AL+hErEZVJkGnh0e6uB52mJKZtjILUzHOQsKUB6hdW4RNnG5bMbul5zcP4zPs31Irg7qvmTff49xW8xiDoyL6p8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEQoPplvx5CEEnG3PkWSyTehasvoBxX/EhyKextuNUAFPLa0FUK
	leufAwABa8Xvm0FaWX8xs9+UF3gwtVnAteQhbz8R211bP3PAeQ+ZK0JwJh+rc0X2m8ch1WS14K6
	0DjbyX/HkG8OU9jr8ASW5shXDx2RKyaMcbRxk3Ly4r0HWc6RAxPABuRcZlkeuEJAoY8A4
X-Gm-Gg: AZFdTZc3mF28tW8HscrVEvJOH9VnGJmoLhzkZqlISybY+hfmiuMCEBQhwVUJrF68Lse
	eHseEZxaMFVaMv+DOrtwk3uPyJ4xzENSnCyUqBiwTAppultlrX21RrfDnfK/aJjPJt5a3Z0c3bf
	kQaP/PYptEcPcFEktE5c36dmcfElaGEkju43IztBUQKye00B4TUFZ2bYgvzgdfwjd9HnCFXzCVC
	52ZLw0M/pNf1IVmzRJKj79tDzL0k7wkeq2vk5y81UWXED3FD6Zrxix37RIP1IbIyjGslaphWMiq
	QNKOG4wG40+IivlmxQpsx9C5e1jEr5y253+7zIssL7SNkia/oXn2CX46US7Z+TM5xoIdesf0/qw
	XnmD0sNQ/Tr06iyP+SeYLFz5NrC5cntWvo25LlP1PR5USvUw6inoncBQWILqBkPxa1nYuMljXXP
	7DgBLy9LqRxeG7wkv1T3pM3VafJoHgEXaE9+DgsKc/rLA=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8527552a91.18.1796612818871;
        Sun, 06 Dec 2026 19:06:58 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8527536a91.18.1796612818401;
        Sun, 06 Dec 2026 19:06:58 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm19986101a91.5.2026.12.06.19.06.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 19:06:57 -0800 (PST)
Message-ID: <7ee41185-c176-46b1-a510-daed1aa699de@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:06:53 +0800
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
Subject: Re: [PATCH v3 0/2] cpufreq: powernv: Fix cleanup of driver data
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261205152653.2722808-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX1zuvxy0AYSfm
 3l5q4xJ8iiJOGAicuOKvG1P/8Zh7T3IJcPK1g26uOtycrGeXDejnCxyOP2sgSCJBPh9sEkHfznm
 Ee8h/UJUsHqOpifCH72Nb9k2X/74ZhU=
X-Proofpoint-ORIG-GUID: 866kOmr7yQEgmVPDsoTvq8JpeURedKfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX41D0xHwfthti
 pt9su0gwXFu+PT2XWb4TEZsRaa/kT5yhpdA1zulNuGKkraN1iPdTDblHq0HW6vp4TKt48s4nYdo
 MTvxp6WRJy0HK65LmJ9REXra1OjFnsJ6ZvEjetyC6zmF74RJUEsZtb53U5XC2iPAkEqw8bg1Hc7
 RTOLlR0jknyQS0K8lcp4NMngmQIKD005n2SlBONIIpoZk4ugqZU7g49HUopGZmvpL/e7F5GYF+C
 jmqhqSdmHCkTcpjQJeBzgmT9qBFQaNm6Zh/ZShoD2gxjT/Geksb1CBv5k64ugROkUUOChLYxTDD
 lmn37D/Bjo6D3t+thtzFIsUly5saNCt1X8pl730Rp2JKTWQZzDcQQ9bKywyt9GicxuoIhtnI40h
 090AbgIXllDMaNz9ReQKPr4BqAd/NYhDFeCDPJ4hFGn7m49J7Zy5SZ5itA2G1dX016R6yA/j3aQ
 XOtDbCfSV8fp6qgDdMg==
X-Proofpoint-GUID: 866kOmr7yQEgmVPDsoTvq8JpeURedKfq
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1622d3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=fULi-HVcTN13A42h6VYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070006
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/2026 11:26 PM, Haoxiang Li wrote:
> This series fixes resource cleanup on initialization failure and
> module unload in the PowerNV CPU frequency driver.
> 
> Patch 1 waits for the frequency limit check on the other CPU to
> finish before the driver frees the chip data.
> Patch 2 frees the frequency lookup table on initialization failure
> and module unload.
> 
> Changes in v3:
> - Add details to commit message. Thanks, Zhongqiu!
> 
   - Link to v2: 
https://lore.kernel.org/all/20261203153943.1001030-1-haoxiang_li2024@163.com/

> Changes in v2:
> - Add patch 1 before the original cleanup, as suggested by Zhongqiu.
>    Thanks, Zhongqiu!
   - Link to v1: 
https://lore.kernel.org/all/20261201160733.3570549-1-haoxiang_li2024@163.com/
> 
> Compile testing passed.
> 
> Haoxiang Li (2):
>    cpufreq: powernv: Fix use-after-free in throttle check
>    cpufreq: powernv: Free the P-state reverse map on init failure and
>      exit
> 
>   drivers/cpufreq/powernv-cpufreq.c | 16 +++++++++++++++-
>   1 file changed, 15 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5


-- 
Thx and BRs,
Zhongqiu Han

