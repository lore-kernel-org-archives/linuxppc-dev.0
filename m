Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0453B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uzr39CEk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0m82dq0z2xwN;
	Tue, 15 Dec 2026 00:05:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253544;
	cv=none; b=hEyXwf8VwVi8Dl+dLaaBnUOgmwVgB6O01xxZdSvHU8BTcnKLOOv5AiYXWdmSqDgNU3nNNgQaTd7g3FOFqrkOBfdgXc3UqN5eYxaWQ/pWZXV/wBxfNDtwtJ40bEd/C7X4D6aZteax6cNxu/Lf5M1BrnBrdKyArGIhHLDCVihKwYG5Dcmy3L2/F1FXIyUu4w0fLJAdbdr4ZhgPSG/qUnpx+h2dfyjq/uR0hcJsgM6wpzKM70s/DcRGnovz0YW3TulFHcUKCx0D351p6z/lHbPdgwKMz5XVIVVCQs8Qt1ulXWimGLETfrDiH+YRROeqcS9lrSnMi8ad2ajW7HK9gkpuuw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253544; c=relaxed/relaxed;
	bh=rnha9u4j+aZ8NE0iBRekNim/MqACzUCHRvPIL3ADnQo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=CrEb7/KHIaDUHoYlH/Mgj9g6p1QwIEqvuFvLaqo5H5B+RenVw4c6bBjEJsEBkeHfCt218S88VIwT9XYGUTq0qxmuVNrPTvrkQBo9C2ATmseBGZbtdiIOaBV/wQ/ip78UolLiCBFoQrqpjDqGmQI4N4B4hcDzhCPuQbcsrc08hwiCI2oCTQL/FD0IlMRDGrTzc/o8EekJPKOEyrGjx0uibe/ZEo7F7AvUdLL5mZJrEhnf32kl7xURG/2Sz2KcoDHPolz5BOZGYGhcUo7u1B5HntZ00eGmaSvGCaeEaAN4q1chzbxplrI/sNYXGtCAJT3DVyu6o5j4jeNHkzDLa7Faow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uzr39CEk; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Uzr39CEk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0m74sF1z2xqt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:43 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUDae1471728;
	Mon, 14 Dec 2026 13:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=rnha9u
	4j+aZ8NE0iBRekNim/MqACzUCHRvPIL3ADnQo=; b=Uzr39CEk7zM7cxRfKeJVrd
	emXgKwMBGwm7FWOKNQqDTFMLiYHs11WMVTv5QV9MxVByq35rALMZIjV11y+1vr4Z
	YjZqueuGlDGl26uT11DxEnaslA/wQ9y7VaYBtnz3ceZN5j9fYyNO1p0Il+JdCpvv
	RzmzTUFUkgUB6vdo8pMTbuxQBeZmNJ26P5Ki47SqR4A5741ynE4bT7WGySgL3SBI
	XruBThXep45ks1+4rQ9QMTkBBeBU3d4bmOZtL4k/sbCzMJkYL9rpoi+bivymYW//
	QOO6+oSkdchcDDQyQNJ2HZAeR1ai40XKxhSYsuue8Ydfcjdp4Gaa5qfzcCIZ4pWA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw19f1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:34 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJIp62256190;
	Mon, 14 Dec 2026 13:05:34 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjn00y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:34 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5W8V11993736
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:32 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 694B35806C;
	Mon, 14 Dec 2026 13:05:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 26EB858056;
	Mon, 14 Dec 2026 13:05:26 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:25 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Paul Mackerras <paulus@ozlabs.org>, Matt Turner <mattst88@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        Tanushree Shah <tshah@linux.ibm.com>
Subject: Re: [PATCH v2 0/8] powerpc/perf: mpc7450: Event fixes, SIAR sampling and sysfs event names
Date: Mon, 14 Dec 2026 18:35:24 +0530
Message-ID: <179725330875.40760.11281261022196000780.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-ppc32-perf-v2-0-2072e9b90009@gmail.com>
References: <20261117-ppc32-perf-v2-0-2072e9b90009@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fe99f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=8GFUFlaRrecDGwMzS9sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: BS6gh6vR6fXiTnhqrwOFHbccUfp0WdAG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzxPonZqy5DeW
 l+kmsooxInHfNfn1ddBpGJ+UcOgQ0D3bgnWHDYplLw6F+6TAqDZc7tKkyAxU2qtXpSP+egXfxm3
 ZQu5wIsHFvOX2UJXeCr8rd6lLohnuq4=
X-Proofpoint-GUID: -GPLVoRWpzPrbpOXeTknVFNJ-m9HNsSH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0HhXeakHVT2o
 j5GU2PqmKz2jIDkz/zf+/ZWkPt6yhKc4mheFN2AydSC2DCRgfVGCxuzo7LMVkhU/FJPLf9QStc+
 +K6Ts3Mar26zAyDPr0E6KSMdUsemGM7jHPFx+5OqcMl9/n1sWaBi+KBzlRZ1E20nd/pdFYgZczB
 z1xyQ1vxx6CxBCM+myhxALbI3KtDeInd20ZihvaYlHlOp9InJC5e2Wodgp+qlYLnKw/Rn8eBCue
 iv/vdo7d/T8OdSzGvqfUPyAfAlJuP2g5V+zjrmXdj8iNxEOAWEtZ6DbbKgJkcSHCGPPWy9GnHow
 +XMp64/VCWD1mKHoY4aJk/RosYj7VCR+EvcoRiWaEyRmZE6WO0XBWcNp3KjIro8mQuU152smZyc
 JcoNt4pELqeT6t03jZ1E6yuKB4DMRrk33qMVmRU3x0jutxnTWMTDpMfUne+jzPhaHmjuuxUfbtL
 7Gi0kQ6lEw0eBINg7vw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 12:43:51 -0500, Matt Turner wrote:
> Patches 1-3 fix the MPC7450 perf driver's event tables against the
> manual (MPC7450UM Rev. 5, chapter 11). The worst is patch 3: an
> alternatives row joins three different events, so perf can report the
> count of a different event. In one test it was 374 times the real
> count.
> 
> Patch 4 fills in the L1 data cache events, patch 5 adds the PMC6 copies
> of five L3 events to the alternatives table, and patch 6 adds a format/
> directory.
> 
> [...]

Applied to powerpc/next.

[1/8] powerpc/perf: mpc7450: Event 0x30d does not use the threshold
      https://git.kernel.org/powerpc/c/bb7105895ba11df35a705a3d4ab0c15bf2e6a7b6
[2/8] powerpc/perf: mpc7450: Event 0x634 counts L2 prefetches, not L1I
      https://git.kernel.org/powerpc/c/4518bb9d81f192fd5be3bc876cd3ead6c45a102e
[3/8] powerpc/perf: mpc7450: Remove the snoop retry alternatives
      https://git.kernel.org/powerpc/c/02b256b9edc541cbe6e1dc3ff8c9c6cd035f2665
[4/8] powerpc/perf: mpc7450: Fill in the L1 data cache events
      https://git.kernel.org/powerpc/c/edc03ad2cc99bbd4270588c591cec71fb5ce7e34
[5/8] powerpc/perf: mpc7450: Add the PMC6 L3 events to the alternatives table
      https://git.kernel.org/powerpc/c/5b5eeee8534422324bd2072d07e4e8d1c3acf5b9
[6/8] powerpc/perf: mpc7450: Export the event format in sysfs
      https://git.kernel.org/powerpc/c/96e7d921022ea7663a68da3e6d4b7f6e27e769be
[7/8] powerpc/perf: Use SIAR for kernel sample addresses on 32-bit
      https://git.kernel.org/powerpc/c/7d2d1eda4a469d819693b48dc509f0f97f9d37d0
[8/8] powerpc/perf: mpc7450: Export event names in sysfs
      https://git.kernel.org/powerpc/c/b9c91ae45d2184d37db468c1c38150362dcb8a20

cheers

