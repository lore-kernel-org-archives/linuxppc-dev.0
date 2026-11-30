Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7F1606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QZ4QVYSg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdNYh2xvDz2yQJ;
	Mon, 30 Nov 2026 23:26:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796041608;
	cv=none; b=F7ea5FjF25DdfAEBGSTk78Whqj4m2HDmlKFdIuhJDpcdphIWGN/yBnQPGSTSVbhZyat4O0fZNcJPk0EEqlvU8PT10nTB4La4HzIhCWtLznc6eirmoD+eaDOuQ8e9X+linnGwVJqCtXnxwDOAvFE0+jwHbp4DzYWyHBiMr0Rw+EQQvn/smxrxZWx91PtxDWLGTinpHk8wjTs1aqnNEvt/OGK4kq/6FkUHnqzaYO68zvlR3q/uEJX8NR0qcK7TRbVRGvTqNafWzTukaU94r1Xl+fBlfsrqxNCtZ3fSXZLCEbL1WzoBlQrRDmj8TFAfnosJavrIHG3GgbUC49jDJWXySw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796041608; c=relaxed/relaxed;
	bh=RDwHQt5PkZZEX2JjOM2flvAqaGAF/D3U3GHvgZS56Hk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=U07919iRls5QoPRfTxPUYqfp1LAbclnyhJWbWgLRvj/81WeYwZfszlaUhrTv2xA+iomS0kB/N3h0xnxvSNSklSoFAjyzYXkS2D8SEBoxi1VxLXQaW+2cNChv3RCX9MJO8GVWkqfChPouSEjLSLzwvAOLZ62fmUy35KXK64uDyypl1Bz7Tw9wpD1305bvxKw6P7ulhN6DLffcVf60yrZjKGJ3UQ54Oq4ov7BCQWds3JKfH7V71hsiSN9eLCm64IGxowZxSe5CMr104HlcbunddmBocPRixbedhbbJufx4N47KjfnVEaY0+cJ9BIdOBcwehXxD+jGX/pOp+STpCXz/iA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QZ4QVYSg; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QZ4QVYSg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdNYg4LJqz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:26:47 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YZN62931646;
	Mon, 30 Nov 2026 12:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=RDwHQt
	5PkZZEX2JjOM2flvAqaGAF/D3U3GHvgZS56Hk=; b=QZ4QVYSg3yoMIYfYIf1Dxb
	X+KKHOfR8BuwpxAbDFLyGkC/raBbLS8DssEHBQvPFucaLOC2LmyC0yTEZKoSXX1Y
	I3AOUdl8Bmq/PSKCPqFgZMAXfINdMQUwgtUU2ffHIgBylTdVavJn08Rri8al7QHI
	1TURMXF1YXNAnZ4N5eoYvpA4phxh9ecCVipFc5EuzV0a5DBvVO6RSJs+bBAtb1+9
	8CWL4JGb3K6b/5ja3i7ZrTOZLKbbLlAVt3HN3OOGez4bClqZbcUi6uCNSsHbWKZt
	99/FuhFYC4cqVXtj9DO4BRBf8z/4SCUkIueabXcBj0jF3s7G31QmAM1e7K2orspQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3qr1j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YKOs907018;
	Mon, 30 Nov 2026 12:26:39 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgms1b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:39 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQZnf42860866
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:35 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D176220043;
	Mon, 30 Nov 2026 12:26:35 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 80C2B20040;
	Mon, 30 Nov 2026 12:26:33 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:33 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, Jyoti Gupta <jyoti@linux.ibm.com>
Cc: npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, Sourabh Jain <sourabhjain@linux.ibm.com>,
        "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>,
        Amit Machhiwal <amachhiw@linux.ibm.com>
Subject: Re: [PATCH v4] powerpc/mpic: Fix memory leak of mpic on error paths
Date: Mon, 30 Nov 2026 17:56:32 +0530
Message-ID: <179604151702.510846.6163340487061154982.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119080118.48688-1-jyoti@linux.ibm.com>
References: <20261119080118.48688-1-jyoti@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXyVJGQ6gTkrNc
 ypd7q8eCgemlN6zo9KuABQOnZB3UBZ8Mf4JQjo8Rzknrh3kFEM5z9TSNruB87sqDi3dgSSqFQFK
 tm3iquFvm3ePTCm+HGc02O7w3Q2yOqA=
X-Proofpoint-ORIG-GUID: _kvawxiI4m4UqIRQlWT1ZmSo0Z_MFhnX
X-Proofpoint-GUID: 6JDLze7Z-QKHBxqxTCUvmsuKzUDwGfKt
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0d6b81 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=2lgBVC9OlpvesdGRJgYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXwLI6b6Jl+34r
 cudGg7lXUyVmWWGRdr2HkzMM/oMxkdHISLONxrxXOfvs4OBQzxqpBEKcGkqVNhQTrdt/zW3vHeC
 NSoHw6eiDNFABRxr8LKaYgVfRCWtiuHcMgabKGCnntC2zdVg/CgADt0YfS6ScFjKnY8D+IViY7h
 vGgIIblIW3T7E7uCrjbd5Ka4JnV1z2SkRXSxGGkJfxFjvCiW0vyftsSaFTuR+x+Ip2GCKTveK7x
 sUwo8IQn3enrOZP2jJssQYI8V1ypOdN5lTNkD00Z2mBbNCysRmireu+iCX4t1QZ/vkj+eRUMwrT
 bkjPfKb25JapUM9FQL7QQajfd+4jvlYuMJSc5S9/l2z/Q74AMZ+ebtM/AUYcNlJ0XXWOZYFZ6bo
 L7JSsNDBF4+r7VyQaDlhwbUdq5OKtMV1HUrVy25YIFIDvXVz/+v2Tjzc2yuulG0f5EhK+lOATA4
 TzehYd+zCCZVCaJBu4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 13:31:18 +0530, Jyoti Gupta wrote:
> mpic_alloc() allocates struct mpic (and optionally the protected
> sources bitmap) but does not free them when mpic_setup_error_int() or
> irq_domain_create_linear() fails, leaking the memory.
> 
> Free the bitmap and the mpic in the common error path before
> dropping the device node reference.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/mpic: Fix memory leak of mpic on error paths
      https://git.kernel.org/powerpc/c/8a810e5cf5e2e7e8ceb43cddc2065713f3f1e569

cheers

