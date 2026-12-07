Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA85606A322
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s/NHI7QP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjdf64Khwz2yqx;
	Mon, 07 Dec 2026 21:30:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639422;
	cv=none; b=NA0/6Bj/iVkfNtWF1HuoC4ATwTTx6yD9bAc0YjUD3Skbdp6DmIAgd5GtAR9f0X8s46kq7gW+qb6bzjtvdXbMTRE/DcwnFue+XoUYqwwSLoH6zEmb9ZZzLIZCrOgOM/rhgrkLpDpfjcO8YBRuGtyQAaGStOoqQYKo6WD6JJQob409ZZ0ByBbSXggRtq7pzX6wgK6mywemusIeGpameCgyqGH3BnTKTT8GqCVJhLn/aruUsIqm9BE4m+Sh5mYHa0hjozFqoozJNT7/vID5pYwbZ2qeOHpba5IAuJLU3tJAHa4zbxo2eEq/Jbav7mXNUqGXEX1ryjI+Vmft8JpM3HjyZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639422; c=relaxed/relaxed;
	bh=tFC565LmVAsP7zWer+98T/fDQ1O9OvCYNFhUEebal58=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=UaWJtCLKURWHWuhxJE5Na0AsQKAjbLjvQ6QficSLfq+M+a2zzrO7lMApXWJg4uZgKkl3G+kabg/ak4MPFgQZm+delj1iITW4xforHWfl/PowNg2lSHTWHHwjbZHWUdHrVJcc/89ri5EYv/6E631fUqR+qMFMLi2IEv6v1S2+90j2mxw9o2NkOOJF+KPGK1zeMz76d6cBLzP+E2JsuBDPa91Zk7uWjpWHAbp6Q8zHB2cVI9m9rl8cHzuNaS9M7IfQ+x+pJooiFeBP8VeOcDEwvJ/XOpoB4TAilHfldDJkYGPU3NepaCnECWUcgkzoBeESVL28Y0qbNFmlOlRLM23AeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s/NHI7QP; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=s/NHI7QP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjdf55Vwcz3bfP
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:30:21 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770HDJ209547;
	Mon, 7 Dec 2026 10:30:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=tFC565
	LmVAsP7zWer+98T/fDQ1O9OvCYNFhUEebal58=; b=s/NHI7QPmzGj/QtZe3hyQ9
	UVVzgS0r2cY3seC2PP7A0eG5RsahPkifGVqooerEnxpkUCXNnNE3hS4uUnXg05ey
	yjXKj9mQsG/BfR78QGrCevEMGxc6+3/eOkhIKERO2u3HlkGp4hjmTCowzHnwvWcm
	3kaavt1BmG2x03kZ3gs4N3KHktvOuwKqQImMcTEcEpi7TT6S9wBjCVVPB6bbGX0v
	Kl68OjIQM3oCF3XMteqluMXwg3OyMSlRH+wUGHw6TjCIBUirBA+7J861ORDzqrCC
	2/ucJH+7CLIpVJX9ccqy55TlrKI1uepk7LmOqiLNxwNsPqLHkFDVTQt/a3jMla/w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7dde7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:30:11 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nFai1397137;
	Mon, 7 Dec 2026 10:30:11 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmrug-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:30:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7AUAQo13632020
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:30:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F37C58056;
	Mon,  7 Dec 2026 10:30:10 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF23E5803F;
	Mon,  7 Dec 2026 10:30:07 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:30:07 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/rtas_flash: Use scnprintf() in rtas_flash_read_num()
Date: Mon,  7 Dec 2026 16:00:06 +0530
Message-ID: <179663924633.701723.18284546228877549538.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260722162816.156697-3-thorsten.blum@linux.dev>
References: <20260722162816.156697-3-thorsten.blum@linux.dev>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxgQ7wIvDAHWw
 oc+Epdm+NaLNb/49YSUj1JF+mowymaWzQT92sONEHbhatnui9e6jxP0DNq2fHG7SjwKkHSQ/VeH
 /tKSFLJdFRNZlPB41uyFVyY1AbYjy/Jjx6XPKEpUvHl3uPi6eCot2wfYBBR0xk3BcRLSbZu+kKV
 Ny/cytXuq5gVYHMNiTsjcBk42tZrDRLInYirteHfnh1j+RrDH4iZdhdC7lUdgcymc9wXvoqK8Xv
 4XpEpbezN9hpZpbA2rv5g9OdVfi2OHa4H4dIiuLE+T2Wun0XdicxAADgN1HD6uWE32JpuLyhXMM
 ycLFqoiJgfB3XJXqLjB2En/3I+J+lf+peCR7/1Bw3QoCkcNOZGW75rGoKs4EWyeKc3nVKvwYBrF
 UTF6KDTtBAeHlHQjA+cPjEw1/3jZQ0cj/X7aGaETkyIblJsH/T8HxP9tQ9ASpyrywKCXKasmEgB
 rrl3bvwgHl6UYEe4B5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX+TAiYuSyjMiR
 9h9beGnOErPc+J+OcclCuiTZO6fgD89g863Yw6h6pq/N1qG4Iz8wkZTiPpLpoC1Z80pds3C+oMt
 WAh+PYg8UJWGix2w6nN8EFskWJi3USE=
X-Proofpoint-GUID: WFyji1yFbEJPMpdQT1yl5hPmeh-GVMcH
X-Proofpoint-ORIG-GUID: Pl8Ww0Ou7OYHw2B2atQkQSi4l8vzMEnq
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b168ab4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=fOvER-6UO8BlstftfJkA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 22 Jul 2026 18:28:17 +0200, Thorsten Blum wrote:
> Use scnprintf() and its return value to avoid a separate strlen() call.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/rtas_flash: Use scnprintf() in rtas_flash_read_num()
      https://git.kernel.org/powerpc/c/1e39e928fdf37982280c4c20437dab10e9a96c50

cheers

