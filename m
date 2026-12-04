Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22021606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 21:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETxaengY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh4D165Lmz2xQD;
	Sat, 05 Dec 2026 08:20:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796374280;
	cv=none; b=Ei73JEwniKSEw6IMWbTk1qkG60eX2tLZkKv6Aiu12GPIG3rS40G5TAEltGCBnBe/JIglnCzcEjkJHKF/CHyjdjmBu/1OnItc4ZZgOFbvopebmkecN9Q5c9dLEWG5O6xggizxnEa1/vlSDzujDmKIXs7T+YRHKVOvWMARwFAAyUaR0htwIuSPYAs10IWoC64tNAyrjeo68Qv51N6AypiCtL+YImGQ+hBZ5GIW0WLk2gJZzs/ZJpe8zTMS4kqbBHZWwhVq8vRVvh0sfztVCLE5JO8ceq+2QFE470//Ei3AK/gc24atPCH9KNKQTm+NXqgPMVxsRa9PwCK3eZE3GUsp4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796374280; c=relaxed/relaxed;
	bh=q0dSGWMNKsKxV1pWOxTLfnoZ0tmgSfYaGsR0fcifhOk=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:Cc:
	 In-Reply-To:Content-Type; b=MaTOpvaf9ELMepiVYdAiXX/jlxJU++4nJXvEQMfqYUEx/0fo5wLqgAQ0fZ7ncZQ99WPCS2Oil5g9yYlyYxFRiagG0OP/R4H1T2UUDFcAEZrN6KCHcQBFZ40Ifn0WT3VMAI9m6yyQZavB4cuYePkpKqOgSKzZO/H1twgMAtoD5E7RDct3YNIZs06j72N1AcANPJAMrVmIX1tNCyHkwOe5I4mZiyWpfdFWDhHmyKuvpolHwAhVJydbDcTNVDpINM7J6ERgmZIvArLcMntB2p2R+PcXAYP7AuhQy+dTTBn/PAOWaZStZdGv2TsmpE9C/UnjrCv4fNCa36hnjWNbJJtrkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETxaengY; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=uverma@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETxaengY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=uverma@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jglbC3jlDz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:51:19 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZPZ41282062
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 4 Dec 2026 08:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=q0dSGW
	MNKsKxV1pWOxTLfnoZ0tmgSfYaGsR0fcifhOk=; b=ETxaengYvBk7QPEctWHXOl
	QtuN4Byf8w/+hjdsj5SKkjVmOoBXVCLq6+JLRAwZzIAAC3ILqv1G2NdzxcewhPsu
	SgLc+Visb6qLqus5dHTxJ3fAZyBkTsP8a3oAzFy/AYhcWHb0irj5AZskaY4w/CBN
	kuXx0SDaDBAooHh3XyJ3vh+UtqhCfF5cRRBu3UfM4M293WuKtY6WM3RaGeNshw8R
	12o51mViOYYfBLbik7mFCzPC2J/PcUg+U2KUL66touqfEuf4AAnLV3xmTlTnx0eH
	HgDf+LpD34V+OQxzqjewbfBh0JDwCjfBsqmEKmEu60i2cortJMzfosZ8OFD565rA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgerkd9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 08:51:16 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4689Zv609861;
	Fri, 4 Dec 2026 08:51:15 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajshvvq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 08:51:15 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B48pE1F21168594
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 08:51:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 728AD58050;
	Fri,  4 Dec 2026 08:51:14 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2FB3658045;
	Fri,  4 Dec 2026 08:51:12 +0000 (GMT)
Received: from [9.123.12.1] (unknown [9.123.12.1])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 08:51:11 +0000 (GMT)
Message-ID: <02c37316-1be3-4af8-814a-e054d0a1e44c@linux.ibm.com>
Date: Fri, 4 Dec 2026 14:21:10 +0530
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
Subject: Re: [Regression] PowerNV: JMicron JMB58x AHCI 32-bit DMA fallback
 triggers EEH freeze on 7.x kernels
To: Paul Klapperich <paul.klapperich@gmail.com>, linuxppc-dev@lists.ozlabs.org
References: <CADyY0-5M0+N1u45RVZN3Tf52iKaXcvKeUaqgdw-wP1B_4zuA0w@mail.gmail.com>
Content-Language: en-US, en-ZM
From: Utkarsh Verma <uverma@linux.ibm.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>,
        Amit Machhiwal <amachhiw@linux.ibm.com>,
        Shivaprasad G Bhat <sbhat@linux.ibm.com>
In-Reply-To: <CADyY0-5M0+N1u45RVZN3Tf52iKaXcvKeUaqgdw-wP1B_4zuA0w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNCBTYWx0ZWRfXwkeymz1UNgmz
 Ajo+swZOPX9niVBB1wYU0LYmq6S275tGuhU51TXT6KgPlkuVBkvFVAMmQMukRIh7xryGfUW6eC+
 hcIxnA3R6sHOmrRe4sdAFGUMekXUrh7tUvCo/qrfYOLwQ6DNuxh3CHSjCiyw5p+kgPyD4/RmGkB
 GbfXwOMgHT1fQmf0BaLv5XupqZV8Fh88c3rOEI/w19vvfO9HjF24DdLMgjOcL332sIGgm04c8XY
 dopRJsqLYhrNx8qvlz5nyLoMSm1UVzyJICJXMh5PlgXbrGyNw8QPutB//JRJ0BLq2jl0/xmZGgW
 v8k3BiU4cLa6k8rfWfeFPljcVTQiJ2J+OUWtJR/EDnxNk1dSr4FgvG+fqXH9wB6zgAOf0vjZtqV
 uVReA0BsmYAd2p/8aXyzj+ys/OVqLTOabcqebcipTQFe4IHkSdOcHzWwpX67eAwSat5rGUj1XGw
 iE7m93TtWzFWw549rHg==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b127f05 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=zd2uoN0lAAAA:8 a=QOR5oHprzR_FdvuSyiEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: aloGb41kIWKnaeSjr7Rbcngbo0JsOrSs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNCBTYWx0ZWRfX/beLHIdgLEBA
 vf2GVYJP9gxCCJ8f/jQeUYLMYEboOBchvjpjnYm5bkKwipYW2GIzi/2yH2lDc4324/p6EMcVSmZ
 68a5e2pV63va5LlH27tJe5GeVaz7kBg=
X-Proofpoint-ORIG-GUID: 5ayNoxKR_r0Hzg8MehX36iAAw41E_aF_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040034
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paul,

On 8/1/26 8:44 AM, Paul Klapperich wrote:
> Hi everyone,
> 
> I am encountering a reproducible PCIe/EEH regression on a PowerNV
> platform (Talos II, POWER9) when moving from kernel 6.18.x to the
> 7.1.x series.
> 
> Hardware Context:
> 
> Platform: Raptor Computing Systems Talos II (PowerNV, POWER9)
> 
> Storage Controller: 0001:01:00.0 SATA controller: JMicron Technology
> Corp. JMB58x AHCI SATA controller (direct root port, no PLX bridge)
> 
> The Issue: On mainline/Arch POWER kernel 7.1.4, the kernel's
> enforcement of a 32-bit DMA mask (AHCI_HFLAG_32BIT_ONLY) on the JMB58x
> controller appears to be causing a low-memory translation failure
> during early initialization. This immediately trips the PowerNV Host
> Bridge (PHB) into an Enhanced Error Handling (EEH) frozen state and
> locks up the bus.
> 
> Conversely, booting the exact same hardware setup with a 6.18.7 kernel
> succeeds completely, as it negotiates the 64-bit DMA window without
> triggering the platform translation fault.
> 

<snip>

> > Confirmation:
> I built 7.1.4 after reverting commit 105c4256 "ata: ahci: force 32-bit
> DMA for JMicron JMB582/JMB585" and boot completed successfully with an
> apparently working JMB585 sata controller.
> 
> Conclusion:
> It appears that the recent JMicron 32-bit DMA workaround interacts
> poorly with PowerNV. Is there anything a user might do to work around
> this issue without reverting 105c4256?
> 

This commit has already been reverted in mainline (v7.4-rc1)
commit 6b28e0e7 (Revert "ata: ahci: force 32-bit DMA for JMicron 
JMB582/JMB585") [1]

Since reverting commit 105c4256 resolved the issue in your testing, this 
issue is most likely already fixed.

[1] 
https://lore.kernel.org/all/20260908190600.226485-3-mario.limonciello@amd.com/

Thanks,
Utkarsh


