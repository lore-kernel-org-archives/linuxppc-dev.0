Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0ED606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MBQmVaFt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjddL4fLzz2y7r;
	Mon, 07 Dec 2026 21:29:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639382;
	cv=none; b=ZKstDGlbdRlTGP5WCFVUHC0qB3VnAXDZUTYmXeMl+CBr2MZbFppQphAIDJ8Q6cz3fqhyPS4xlFi1qAT7XuGRj4QLhuAEaEk6JJqYoqgc01VcF9l+Coe/N/IDGhx8VfKbA8q0/6xnO9J8mG5m2tSLh1LtUgwkRNUbTipdMIyJp1/+D0HTl4EJKZDfA1nNCiV+ZYb8QNrC4RhlXDd49gnd/PoLlmpcZEKb5qPOjsCVEddLDMPwBiO+crQAGbfUGu9PSeqeVhJ7rTjiz2jC25F/bVXGzlDQUyP3KLjfbM5NExn003UNX5QSOHJ6I/CzGCc0zf4AsahB0yktG7gwvlyrfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639382; c=relaxed/relaxed;
	bh=psy/IfNfCzjo7aoj+zpuqtDtc9/d2lx6jUcpdL8U0aw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=dXOyXvEUJj+ZS3XhYkTxXvvWf+J4HZlLWQi4ffmRykzk8dzCHEdOkfO4sX5F3yGbUyE4TTOwvIZ4WhypihYlcN5oSMPAPiefZNbHyne7eHdW0xl/E/OyFdbZt9uRGpo2eH9bKPoGfjwbLSRSXeCfzluwhcdvVNlpQ+JKOkUj6jbh65IY4e+HcdkqHEZVgkO4oP/xAZWVHBACTefmd35opYSGwvUilHVN0N/8uxw0Ts3JLo9gDM49kjTEIBbwzz9yOXJzmNlZtzdoyabWLkTDfuNQYwT2HaxHUuJFLfRGnfG8aRrelOK7CijIEVDGa4bVMBJ0bx/Jvf3fwlMAWhFzEQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MBQmVaFt; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MBQmVaFt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjddK5jknz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:29:41 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770QhD1488639;
	Mon, 7 Dec 2026 10:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=psy/If
	NfCzjo7aoj+zpuqtDtc9/d2lx6jUcpdL8U0aw=; b=MBQmVaFtEBc1O7rTOq7PxF
	laIC6hPQrVaQsKrhtlk0lw3hwaQWcAZJA5FUfywnLgZgTSc29WmLCri2eYl9fdps
	hrf/2B1QMed1UDVZHEYH5pq6KlPeAFR5ISvHE69qmmGHxHVbrGm4ZjKOnMQWFPw+
	51Y8vH/svzijLfj1uM3asRH3u6rVnwNmDZClsvRuuNxmIT83Q6AwTSKTXiworRNT
	gjoyy+crHeOtRjU2YBYnikx4BrICIcSqpsPtVq2RS5d0HWPfBb00BHHTv7sDbd2S
	bpItKkq/EV45iNwz9++ShrWJtMjp2T94X6ia3EvkCJfa2pAlibRc/SAMI/8/UEcA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s03hf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:31 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nHFM3226375;
	Mon, 7 Dec 2026 10:29:30 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4kh9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATULn30212556
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:30 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73C6658059;
	Mon,  7 Dec 2026 10:29:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 125EE58055;
	Mon,  7 Dec 2026 10:29:28 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:27 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, linuxppc-dev@lists.ozlabs.org,
        Rob Herring <robh@kernel.org>
Subject: Re: [PATCH] powerpc/mpic: Point the comment at the surviving binding
Date: Mon,  7 Dec 2026 15:59:26 +0530
Message-ID: <179663924640.701723.7726348889611984493.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260907013357.22885-1-kmehltretter@gmail.com>
References: <20260907013357.22885-1-kmehltretter@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b168a8b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=DGsIiLFstOKCBnkqHSkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: K7IQ4-QEQ5-lkYn9cshuNftnD9bsFp66
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX9TH+yAdARK5y
 UUwR90cWxKHe+fgFEojqQv3KiO1PsqVlsHOpSX5XgvNyANY3ayM2aamS2eyG+JXjVYuK4KAofWq
 AYlLL54f5DGBpxquCQIdNEH25zyjFEpvs4VIc+8EMCOni4jo9GPT1P4TQQj3MAlKXhN6WnrW4KG
 0rokoHW+Um++/uyoQNKovVhlDefQENePuWvPhkg+Mua7uFzxwHFuN09SSjhIhU85PMyzKY1Xq18
 OTfAYy/I/DEg8jRaGcpk1IBzJJc8yha58s8+4ToaRFgXrF++jOoG5Tu07D+aNn8L0mQ3vLNIcwX
 SlviMe3T4aRZqNbM3Plk8EAHdgry1U7JfJfnNBrMLmCzmdNErLdD4ipWGw4WBtSVXINyxCjRLXg
 HfrVbK3zdPWoXmFE20zWZkEXI4epaircCJOpi8xH6lZlpcNxAfaCrEqxNnASvBr2ML3a0UBa3ch
 W7akvTYqiZVT1qqODhg==
X-Proofpoint-ORIG-GUID: o194w-3l5MjiEazCYhnVwkgQSALb5q2E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX4ZWPytIfkf+u
 p1jZltymM1oXNERZblKHejUgBHAabm441ri6hd+vNmLXK9OOUnCGUDp7R1sxnj0aAtphm/NN5/D
 BNHiC0jjgBXHrbb8OIjdqcryZ07gcuo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Sep 2026 03:33:57 +0200, Karl Mehltretter wrote:
> Commit 326d25198112 ("dt-bindings: powerpc: Drop duplicate fsl/mpic.txt")
> folded the fsl,mpic binding into the chrp,open-pic schema, so the file
> this comment refers to no longer exists.
> 
> Point the comment at the chrp,open-pic schema.
> 
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/mpic: Point the comment at the surviving binding
      https://git.kernel.org/powerpc/c/6c5848667dbb160338d0aea7fd0a3f1cb40292e3

cheers

