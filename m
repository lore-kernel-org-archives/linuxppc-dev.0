Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB1D606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 03:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfvdDbwC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9mh/sLD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjSF555d7z2xlh;
	Mon, 07 Dec 2026 14:26:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796613993;
	cv=none; b=D7mPts+uu8RloQbKVTOCtQCkqa0Or0pQn8fpMYetP/KJOrNYnftKt4wG85nwDFkMMJpAlo8dREzHmTc4ewMMCBVNhQBkck/y8+UqdO0ROFHOJqr+8sGR4Q3Vz/scEm3JkKHdQVuTj3oiE8tx53Si/wf2dCP8IV7WShPErviYL/olXwQ3l6ILUkSoHOCpvGFkLh65HHeD68rqqCEgQ52xvhiEuCrLjCqoremQhhbr8Q3dLzFTxca1Bk3vKGbjCxFTk83af8doD0CLEivjkE/ASkaR4RyPQ8GWhNH1/C2vHRkiWFlFwj8QarQWcnSgOsZvXccAXU6+vLgaguRNVJ6Nlg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796613993; c=relaxed/relaxed;
	bh=6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=KnrHvUV7JZfvUejN+LODDogX58u7rTxI+W+jaJp1yGVXRzGTEDCaSoOS7p++gbxFy7h2r3P8pX9BfLpwXmtfjRpsZZqLHU7Qv7vTX8e9rtzqkR443XLdMZ7dIFD/JB9MbgKA2tVnf82oEMkhdncjlFzY8CehJTbBl3+CMoiZ+iHOtuLIJP5Tp+A8pGOdjp2iOepo4SpTJSzZwj+EIEA1OeSikGSTwEay0T/pTuKi6LmVATPjwf9QM9TqNdwyKfC4lUDH3PjufXpLQBg504Btwvttk2JrSuhSlcH9JopPfIHm/lJhPQ8Eiq0lUy6988r/8SvGr7d8oGDDurAXb9l8aA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfvdDbwC; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9mh/sLD; dkim-atps=neutral; spf=pass (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfvdDbwC;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9mh/sLD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.180.131; helo=mx0b-0031df01.pphosted.com; envelope-from=zhongqiu.han@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjSF43pJHz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 14:26:31 +1100 (AEDT)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73QOZC459369
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 7 Dec 2026 03:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=; b=mfvdDbwCTbwOzS9R
	vP5YhReIXmLcFi/lUh6nB90HfE01Zmfnp2XEVO9+dcTzRlxzpvD88sPqJldfTWum
	H+xCmWdVEnS97iYTxsZKYMg1yqHujxJVVzaHjNvoLlYDWHDV9qnUvKcKtDbaHvf+
	QomP/dJ+VSgVfU+iDA/+noNsEkjXjdxcBYx96ImY2ZiNCiFPK0VtLoTuJkKICl6t
	jCRRw4TygwpO11oSTd2aBndCH6ffkjjVGZNyw/5zRC9435pKmm6gjGK5XvaECSbf
	oXHR+NA89T4tic4I+YzkwIknJ4GXdEDHKFagmV/rfNhP2kzhy8cCEtZGzN3hJ58S
	Mq4S+A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwa5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:26:28 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so41701045ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 19:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796613988; x=1797218788; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=;
        b=h9mh/sLDOkfLuKt4zF2FRnowZSrMMdqNocAor4JbBGqDfYAYUZvAPwRBZdnf8M9tRW
         DH9cN6wmjAchHGvpT087icnd5D6Z22TdIZ1NLq/7yZbIz7HTovnZRB5i471+EYdOB7uk
         0l6FRMyuK9Igq7kyMm8gsp9MspMe9OE0N0p06VEwQNcMnyyx7NdyVHQGRKicvwTZKBMT
         5qyLF9cidyJOAMTV3j2mC5Fdwc/8136kLPmJGaIVonNyzxDC3DgMlzRoibfvJB1lmOP0
         HaTj9NhuT7S0rxNVkAkIOS6x3puFa5zKJBd39da+rhK5CfAO1sqUPRzD8Q8gMMjGo5dC
         iKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613988; x=1797218788;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=;
        b=N8lGx4tnmyy8WA3SU6OLazpEYJO+CSW+XPIXmFmq04c26lTI5Dn3sS3qEGkjVoBywS
         +gk+zqtaJ3ITWpWc/BknnpzO1VVlniQRSN1sRHigv25KxoJz5BJ5e/z4W11683x3AASm
         BVVieQ6OpmuAOQ4deYVcisHXXvAFeQeyvOerXCgGIdkVSbmA08xIEJyy5CiyW3Xdd06m
         LhqDCrLkIJJLK6wF0lHvmL2lviYfmm1MHaNV2USDBEBbCuIqVkprcKXOmflb9+hobYEI
         dM3RoV9sQ6b2JPsf48DsmpxcrGnuGlRHDY1Ye1yLjstlk+hipzemKoVTdKuVQmj27Cci
         dHyg==
X-Forwarded-Encrypted: i=1; AL+hErGy1BnLQUNn2S4Cj04GCvt7yZLF+6Nj3RTUYF5Q+He4xr67aBo8Z+hs2CXoRGHOIu4JbFnRfTQlkUtpCZ0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHJcGzq+n6ovqAunItMqADG9U6pmtPhtu/WOCMBZIMkBJd8stUz
	tB/sD9BrzDidg6W5eE+6ttIGPDloa42ETzY56ZHRwDXBoytXhV5GTPwo2tvsRu7Qht/W946Ej7p
	qshSTEJLMdXBAh9YPtU18rJp5avuEP+p3n+1Ja6Su/LKAnKpu/1XvKu4UqSwm7w2JjU4j
X-Gm-Gg: AZFdTZdTzVwI9WZNuJLzgJu7kish4xQVqDFUErE+8zbKCug6Qq+pUW2BelcExG7tut6
	17KyhWSYfOmHjToQw89KDWOJNsZk/tvwcU95Xu8uj+DFbLiWJ9aWlkZePP5lSYZ4Bjcp5uShs0z
	ZUUKIO8jII92E6TSZA0SyerwtuQ2H52foMg8f/UF1Vfet+iH9rNDvjPqtgyYsx5m+Rqul5oOrQt
	sm2YsWy8RTHPLSQtVgzxae+Bnr2tnlvYpImDu259s/3v6e5WtQWWwTYiogOOD5cqJ1T0+pEe6fP
	ff8nyKW1lWQrvq8Z8IHWn4jIaFyd3nDXiYFamqbGVVT1hqPbSJVvZDUX0xkImavKmK2gvTNMJMV
	ZTDTS5GIQCWlDRiscnzagBdtlQRHqhS6s2ALQ+p+oA1C/lqDou8JUOp9Umpjk/XBKoCFen28tZD
	XJ7TOhhr6BXdL+A9UXIVxGtPfm4tRpMwT0nANG+KMSXzk=
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr113851005ad.46.1796613987820;
        Sun, 06 Dec 2026 19:26:27 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr113850695ad.46.1796613987220;
        Sun, 06 Dec 2026 19:26:27 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ec40sm41839725ad.72.2026.12.06.19.26.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 19:26:26 -0800 (PST)
Message-ID: <d79b74b3-8c02-4414-8b32-4fc297a26499@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:26:22 +0800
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
Subject: Re: [PATCH v3 1/2] cpufreq: powernv: Fix use-after-free in throttle
 check
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
 <20261205152653.2722808-2-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261205152653.2722808-2-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: DYVWbHEsT4Hj7oMiLue45BXGR0Oa0jeF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX0VdssazfdWVH
 b7Y1W13zJ4PCozS8YXzC88o7xloWbsiH4gbPl0JBSpk9TDS84zkQKnV3ce0J1rIcS8HIp1N1nYH
 cb7aKa9uGlms0mJJHho1qxuKKVXWHjl7h4a0uqaX90+MWw4yDsnlv8IBvXZWq652/Q7W7hXEM/7
 4QsUYcGLYUpSk3uRvXXondZfKjYNI370q9+EPIJQgtRQULL+F7N/nwoAUNoFiBbjzf/yo5IIt7+
 wyu3nrjyZ7sS6Wng15qVqvy2APiQYPUxX7aZPyzDU85WMjCRiP9xiGtNH8lKlFAMPtlBMxGM/5l
 1fPIxzRfBGSRzJEfW76ZDDN0A/Esc4himd7NzX96fdUkliuPB7yZ0QG4fybTgWWS14aE+6zalEA
 favI3glnuEsuq5rWGimOtcwvgKd0wk40QHAyzEq0ilkTdY0w3C5E4NB/OnU1Pyj6z2xPZ6pTSPL
 bL1nhzQeAlq7D2h3EFQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b162764 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=bpQLtI_20f4e2qf2YcwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: DYVWbHEsT4Hj7oMiLue45BXGR0Oa0jeF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX3lmW8EC496KE
 +XJSvg8KqGTZppVo1xg4ra0U0YybPQUieaJb51fY+jhApGLI8q0DdxkpkAFNjpKP1odGdNoyLCq
 yafft3mUkJAzKUHSyS3C3gZfgjkMXbs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070007
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/2026 11:26 PM, Haoxiang Li wrote:
> The throttle work can send an asynchronous IPI. Its callback can
> still run after cancel_work_sync() returns and the driver frees
> the chip data.
> 
> Make the IPI synchronous so cancel_work_sync() also waits for the
> check. The worker runs with interrupts enabled and holds the CPU
> hotplug read lock to keep the target CPU online. The check does
> not sleep or take that lock.
> 
> If the check runs on another CPU, the worker waits for the IPI to
> arrive and for the check to finish. Only On-Chip Controller (OCC)
> throttle events queue this work, including thermal and power-cap
> events and recovery after an OCC reset.
> 
> Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The work item runs in process context with interrupts enabled, and its
restore path already sends a synchronous IPI to the same chip's CPUs
under the same cpus_read_lock(). The extra wait is short, and the work
is only queued on OCC events, so the added latency for the worker (and
for anything waiting on the hotplug lock) should be negligible.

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

