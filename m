Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9708606A32C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 15:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cGfzggca
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp47J2L0yz2ygn;
	Tue, 15 Dec 2026 02:37:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797262652;
	cv=none; b=OplUWPqASAnXzGQAZdovTqp+q1Plft5FEXYAn5//o/Dck3+cKQHq5yaR/E5rdDBQOncCVBs+JsQ/aSqTwWNVouWVdHTSxJyJz4gQCHydPFI3XQA8kbpp5JVxId3qHPxMLhra3OqCckZiFMXHRqp+xWhzDRN3VU8hNRnFA6oi2odezECthWTV6ZcgDwAJMmjOUFfZyVoYRr+HRr8/6KYY0zU8tBmDzLtcewZM7YsNEVT1iZA0+4Yg/yOdOFUJ0fMtzpdOB+3CQIL2bc4V8ih61duVWUTfeaV/bV2VxzQ0Ea5ph3DOS7Ex2gyAhZXh4SqiJl/UNY0Y5Nj9of8aOjntVA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797262652; c=relaxed/relaxed;
	bh=T0SVhMkpEfXmj54EB30OPd54GAjZmjA+lqsHzTLSb7U=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=hTYfZkitZcvYllg1373rlOFoc+5PoTN+N9eL5PJ9fxEyIm9T+aiMsmaBkU6Vv1a7NzlDTJSnYIj3iX4vu5DqnbvB0rBfVoTySFPCFwjP0cH3bGKnOY30vmhl+CEqCmXSLv7cvepea3oJ15eYMUIGuHjdbS5JnnKE5/Su/RweK1RDxn0sUlrUTBclFq+BOsWkm2cv64/3/Czbap3i8bEvJ5vQzLMU0gbW5Z0IuelEFXyubKIFDnSYgx+lVj2MGtUPj3AkT6KJWwzoZa3bfhXu1wRHLVGq3zcrgigaKXm+bE0ijxibiUbtvaB8HIlv52OZL3w5g/F1tWXYoWwVZGjrCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cGfzggca; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cGfzggca;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp47H2kSyz2ygJ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:37:31 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEE0Ecf1782210;
	Mon, 14 Dec 2026 15:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=T0SVhMkpEfXmj54EB30OPd54GAjZmj
	A+lqsHzTLSb7U=; b=cGfzggca96zRvK+MT9iO189w/hKx/fwu57T9tcusikv4DB
	kiAGvpfVHyb/7xc0FwD/7xVKYiW0GZQd6R6FX0yCxk0En4L52Ze1K6IeqlOFCmwF
	ewRDD21O7gYu7ZKXyITX+UJYxarnz64OAPeRlLIW2IwSdbGb56y5QpqZ0nGDYOAO
	JnBFzd4Lj1WaflSCMKQE9deKCyoE5dEdWsgAnq5thMWNgLsMnCnyUS54cOWMxJiA
	mM4zLKRckP5oq6HJnhwNHeX1Lx/Se/r/MO/MPlLOSpZ4mCUY0D8PwGW6+l0qhcvo
	eVLaA3+PHrqU/P5Rzu2arVR6jzpHPC/0J27t5KHw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb9kj3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 15:37:27 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDnS1Q4043711;
	Mon, 14 Dec 2026 15:37:27 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgdb12-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 15:37:27 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEFbQDB24838776
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 15:37:26 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 241AB5805E;
	Mon, 14 Dec 2026 15:37:26 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 89C4958051;
	Mon, 14 Dec 2026 15:37:24 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown [9.124.217.44])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 15:37:24 +0000 (GMT)
Date: Mon, 14 Dec 2026 21:07:19 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Timothy Pearson <tpearson@raptorengineering.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Ritesh Harjani <ritesh.list@gmail.com>
Subject: Re: [BUG] VFIO amdgpu passthrough fails on PowerNV in XIVE mode
Message-ID: <ayALqkqJ832z_HoT@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <191178034.36227.1787849576996.JavaMail.zimbra@raptorengineeringinc.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <191178034.36227.1787849576996.JavaMail.zimbra@raptorengineeringinc.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: PrYg7SyjBng8euQZex-5AW0SkUWPTT8u
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b200d38 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=6gP09tz1ESeacOv3ZtAA:9
 a=CjuIK1q_8ugA:10 a=Qzt0FRFQUfIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX8x6fwINTa50G
 KJbYfrsV3BoY+3NMC2fX3aAPHq5jL8G5/8PUIhtyuREPkZqMpR3Byxl1uxArbL/xeg9LNkuzcEA
 XRW2lB19CyoASkJK0uaCqJsxKfrSClpK+t+wjO+MXG1WzZhQGpTDXdAaq4/6vnlE1zcf30Yj8T4
 gpUV9a0TwJESP34A21dagD4FH3DoQ3TQwGvuy6W5NA2sxIIvL2Fsb6wpuChdMYapxvYgIUkqShY
 ZqBbUo0DfYu1HuyYP2zN3XgoFOrnKlnYcp3vc63BkbBKpJOkwikZvAv1K69rosGFrqIKQMYDMCg
 F1uMdmDeJAWYcoFo6+ippbsCfGIHJHJOzwpoQ3nmSz7BzVYGvrXh239m4Zk7ZN6tpuvR6Guy0ty
 o7QckSaxqzo3ejieT3msxSoLfExsp3z6C9GgkGZMPxiLtIpjhGysXdwBcBx7TS3UcjWZm0gFPRh
 YNtX7KPWwRWAgO0IJGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX3Gi+0e+VQAc+
 NPuZuRS3rzTO4Lqpha8cxlvApSdzHLjd+kssNZqXYNneMHW2zryPMzPl0nNf4oT6a+FajdTFo3n
 CjG15ggkGPCwLvohfqKNWSg/ZK0Ylag=
X-Proofpoint-GUID: A9DERAFq1Ph4FtfKn9BppvtG84ZJ3HUx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140061
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi,

Apologies for the late response.

I tried to repro the bug by passing through an NVIDIA GPU to the KVM
guest on P9 PowerNV machine. The guest was debian 13 stable, and the
host was fedora 41 with the kernel "6.13.8-200.fc41". It looks like this
either is an AMD GPU specific issue, or a debian specific issue. I'll
try to do some more testing to determine the exact problem.


Thanks,
Gautam

