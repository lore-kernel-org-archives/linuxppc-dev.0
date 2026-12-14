Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB97606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dUXb5PnJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0lZ4pCrz309w;
	Tue, 15 Dec 2026 00:05:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253514;
	cv=none; b=Atfnl48KY05jLQENhl4l1CeSWaLjOuxKc6Pm/hM1wvLCEIrKzEccWIPvopMP3EpQMjpolfDoYWtyoekCugsnCaIXdoxHTEw4RerDt9id4DBpaYZt9sZ34+oW2pEIWb1BQbsn08456AKqyyVlvPZF8UpEx/6Wk1r6VWWrxCp86oRsOOmE/uEkrUtgEQ9qm7ry/cKhz1vn+srM/Q8XqR2GhuNJ19zwC7KL3PNr7gPFec0n+hNyTFRWYf6bKVUbNunOKq/eGmD9m4CCIyOAj4XusuzS5eQqiNPzEj28r9LY/+I1aaumON8/n/gZ6CeLb/nNKGdBXtUC/G0FHvmuz1GT/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253514; c=relaxed/relaxed;
	bh=I8qLEMyff8IwppB8nZ5STGBD14yDco0oCpdER8Gu5rs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=MquOqslv6WZk3ueBaxMWLldd4gLPmIE3+WYTqqg8CoVSMxmutJD0ADLDoRowcGzUpymjX/eh+ViQi87XUpiT7cZrWVXX3UxM5dN37uJPSekuEM6yhEtEm0b9f9KlE9Hc4EYGWK9XZWpm4og/dvUVaGaQz5/C6KwxVub8Hu4Mhjxprg6BUtqHJZJbQtSmEUpArALcsK3E0zvu/MUasSh4P+7ESbmsG1XSkjlq9FRdkiEDlw/FKdeZZhP/4WObHRSbZ0azBT2o/0UHZPqlRjXVLor11wC9753KtYn8W1CQyPkfrcGICTvaKfVgCv15R2uyi3+MYisX7lOMmGBvfw/gZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dUXb5PnJ; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dUXb5PnJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0lZ0S3nz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:13 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUH7B1613111;
	Mon, 14 Dec 2026 13:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=I8qLEM
	yff8IwppB8nZ5STGBD14yDco0oCpdER8Gu5rs=; b=dUXb5PnJKKq2SjpuqH4b/B
	A/j+Mx8OBdZzGb7bAFu08vMhFilnoAqaePxzytxRkM08XMU6MqLAJW49Z42c5lAd
	Joy1D9/EkzfrkY7Kbphq610Uq4tebdO6YXC6BTI/jDixvDEQC5dmvSP+kP1yQGOk
	VTkfIclFdG9lYPeQ8IizI7aAXbEvM3jTMPxAgU5yzRbRx1Wt10MP/YKLewljemn2
	ys/4KKmrCHkWqiQeGVVrAvxqB7yZYVUoyxQm/uGm43h8hfHUWixpQ4uHuvrs9wdZ
	nC3sdF9kxD1VMPdwfcw1JNWvP5dEb11n7YI+2NEyO9kORQsFiFw1a2Qu8MyTS0Mw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdrf4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:01 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJfaw1918462;
	Mon, 14 Dec 2026 13:05:00 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gvve3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:00 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED50YT26935892
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:00 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE5AC58071;
	Mon, 14 Dec 2026 13:04:59 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D97E58066;
	Mon, 14 Dec 2026 13:04:55 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:55 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Randy Dunlap <rdunlap@infradead.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/sysdev/tsi108: Remove redundant 0x prefix in tsi108_setup_pci()
Date: Mon, 14 Dec 2026 18:34:53 +0530
Message-ID: <179725330883.40760.7570719014142097638.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104165857.174285-2-blum@kernel.org>
References: <20261104165857.174285-2-blum@kernel.org>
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
X-Proofpoint-GUID: IfyMYrnwbMzlnn-LboH7w_TneV-Ao9xb
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fe97d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=LclfTXndaNzHOPvC3mYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4AAxeeWDTCV6
 nc7Uhx2CkitjFp9Dj7QiIXwPq0TyjMnrYzD5YhIRpwyTct/JpIaX/8UmO2c/FLbHlGVpoainBR3
 JXxIpxMUca7WA2PjRRf3Ba77utOp/fw=
X-Proofpoint-ORIG-GUID: X8n4RNPPvcX7H1sxu63Zyz-fbyII7dBo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX/uCvf+HSCazt
 ajJ6Z9SMSN1BGAFK/CqSs2JQFfkczLlGnVMJibVznkL00/jeSzLdVmfy1G6lywjg6+y/kAVNafu
 deuXrMrsNMRiNP58nJ9pYqlZmD/tr8+BEviCVJNelcA7sJ5ob8oNbDflTpWNqVh6csr7V2paa6B
 KVSgDsKpciao/QTi6Posb6sQtqFGdyFWdHzRChU49VGy+Ewq0ccbYfRvZuHXTJAmbLV6c8R0oGt
 Haruk+XMnFESEcmY5uMDKY3KrtqyqB4Acmem7F46pYrsb8KtlXPV3VY2A/Egk54cwR6mGULoWZx
 VKso3rgirXfLm57ABppVxaYhZZxrfMKtDnrnCxaD9iB5tg+SKgUqrLaY7tBVPc8Z/ebKVPmpg/V
 6JetDabgK6a3zsnYQpCPYF6tttDD/qOHoljyT6uL+nESWoJNgNXqt7yNWN/V7gWW6oEhWOwduCh
 tpGv9fg6JdZoDN0dX/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 04 Nov 2026 17:58:55 +0100, Thorsten Blum wrote:
> The %pa format specifier already includes the 0x prefix. Remove the
> redundant prefix to avoid printing 0x0x.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/sysdev/tsi108: Remove redundant 0x prefix in tsi108_setup_pci()
      https://git.kernel.org/powerpc/c/99f0f89034f55abad561acc6d85f1338c7054633

cheers

