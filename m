Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C76A606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C9RlOwrK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx6365835z30TY;
	Sat, 26 Dec 2026 13:28:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252098;
	cv=none; b=WH13WYCkPW+kEf/lAqowD0Rjq6RtvudJggsurdTX5uJNJNBjdQh1QDJ2+0O/7WK/LTxJrZgI4qFpZ5vZs+LEWOj8FCh3NXDLmNsR4O0Z8RASyIxyHRBfbY9D2KJV3JQDXSP6CPUn1y4yLAfyY+WP+V1a7JAUPLG9s5RQwB+s8xyCWhMPaQbkzjEd3P/CscC2g5sjJguS0QzXZA/peGpXMpqpnD41w+bTHfitRwLK+pbBGPlO7+m433Ahs/TY9XX0amlGfperoSJJhyOYot8HhbZp/DVju9willQ5I07UmTxT2G1VtTjD39I4U1/4OBVzK3oOQ+PDdtBgyLLXAixeWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252098; c=relaxed/relaxed;
	bh=FOB4D+BzqKiTSKKxHTr/jZe6kBi9krjnciXXwzqDSdY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ZmpaJcC6Jkr/1d8afkE1c2Ywh88piFbYJXfKPXrjGTb+THfDWnAkv7uLt8828kPg+wnIKDsmxs7zPLAsGpS0Z7Tw+WAUAvfCGazHDQGfREaIK/l7naUhRlnkZiEL95A3cjEjIc37JKa1ZeWqy6y/aHExyiy7+ft3tckMcE+A76YimknOlNmoFrZ+QVffqSYQ276Y+ivXbmuxpYVFeCmy5hq9/qgz/nt2yXZ0/gvjoBKx1uRIJPz5v0gYCYmOSv4UQB4323t0/cVga9dGXweVedA0HarihuACHJkRIAjixIwzXLDozYLlx0JVgmUiM5omUzp1/O3cR9yWJ72ohw2Otw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C9RlOwrK; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C9RlOwrK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx63522Tcz2yS4
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:28:16 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ1WiBj1240684;
	Sat, 26 Dec 2026 02:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=FOB4D+BzqKiTSKKxHTr/j
	Ze6kBi9krjnciXXwzqDSdY=; b=C9RlOwrKXGsXgxfdYIQ6Dwf89/0iw/g/v+qxS
	tc94Ph5uyUmeA8q+Sov+7ZdBrQrgLzo2+hgyql90gL3XspvBlvCFAvZk7A/mAda6
	2vIJGZZMllB1us8sIHGLr1Fe867lyt77ujN/e3C8aP0zCwGQwVIVGI7F/Ou6IL70
	17jaAvWa01bQn/vTpx9Ub9xhJmuNhjli61b0KUGa4H/ZM1h1KBmZcmzu+38byEbZ
	zUQ4JZgTxE64CY+VLNYYqBmPB7U3NpXWYPb895y/ZkAdcCNymAafaE2qwdR7hKQL
	LUPRynPLZmNs1f9R5G9lADHg4eGoW6ZinWjdiHefGH7F+aqdA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dr2t6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:05 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNncCL1116940;
	Sat, 26 Dec 2026 02:28:05 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgsa00-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:05 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2S3Cm45285884
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:28:03 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 530C05804B;
	Sat, 26 Dec 2026 02:28:03 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 592FB58055;
	Sat, 26 Dec 2026 02:27:59 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Sat, 26 Dec 2026 02:27:59 +0000 (GMT)
Date: Sat, 26 Dec 2026 07:57:57 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Nysal Jan <nysal@linux.ibm.com>, Haren Myneni <haren@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>
Subject: Re: [PATCH v3 0/5] powerpc/pseries: Fix CPU NUMA mappings during
 DLPAR
Message-ID: <ay8mLWzNAjYzu-eo@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261225072818.125821-7-srikar@linux.ibm.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20261225072818.125821-7-srikar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX4ctUcjKU0xqE
 zF/lUV86pil275RJyx7rij2WIVc6wKwtUB8PpkCLsGaLl8CqS/T1HvdBhHB6vJBW9vUhrf9Ax8f
 btmpoylXd10qTEOASgvSUv3WGMaTi+k=
X-Proofpoint-ORIG-GUID: ZClIHCkl4_YfnAoQO3v0bQlrbYdScwL4
X-Proofpoint-GUID: ZDUy8loYq0UuxezqLxHNLGQ-BM7YM237
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX1y7Wzjb/he58
 KqkoI/apGZz41W+XQfAhehIec6GDy1EbsVlwgXB82hEU1OTZtvzsKWFYgl0JtOMUVJBS9wcpp71
 JBr0N8ozA5jOzwhjQSLPZHOqFTnQecHiG6P7SXDFQZNIuLVBhxZuXDneY3wVQ5DD0MwG4kN+YcP
 /G5DwrTOJpVPRWI/lYa2aJKKNv8MJHEa0HIHTQtPJqZbMOuBb0pf/wX/yzrk22cnivdjPV0bONo
 985Tw2qggSEdAaW1OAzY4tjgFzwprQ5kg5UXk+kuFufs8HmHR8ircw6S84eqwAzA1ntmoOjh+CC
 ubqZRqVR7YHTodvPSypVSkQy1dqyXMikx0SZ5QSIzUVnh3EvJvi04KLjEEno7CpLQWCW+y4v0Y6
 SciP/ECIO3hjVmAho1MP/LTglv2UxXE47KUxSS+DLTz2GSbrDRCGE8Hpy20+iICk7qwgSg+JO+X
 3oN2wy6nHwotD2oJfZA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b2f2635 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=Ec8nTRrqW78YG6mc6W8A:9 a=wPNLvfGTeEIA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260007
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Srikar Dronamraju <srikar@linux.ibm.com> [2026-12-25 12:58:18]:

> When CPUs are added through DLPAR while the system is running in a
> lower SMT mode, only the threads allowed by the current SMT mode are
> brought online. The remaining threads are made present but kept
> offline.
> 

Here are comments from Sashiko for v3. I shall respin v4 to address its comments.
https://sashiko.dev/#/patchset/20261225072818.125821-7-srikar%40linux.ibm.com

-- 
Thanks and Regards
Srikar Dronamraju

