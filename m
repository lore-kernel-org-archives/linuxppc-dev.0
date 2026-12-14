Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD36606A32E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sL2oLNnV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0lV5N2sz2ygL;
	Tue, 15 Dec 2026 00:05:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253510;
	cv=none; b=k6dMYLoGge5gu8hiPUMV3SnyTP3s+HFwRXxHN2z0Tc7+p+HBMRCYyIZYRsxHWnZRT9eZ2CzVWHbSpLjO+yk8wLlHET/vTXya28EpsqTtFq+Up8YgJcsVcmgckTzXuSC3nk6zr+XgpURbBsQcu9qKoGEYyg6+FFQjXg+HbRAhQSm8mkgCCTdfj2S6jCa9A7lRKYz5cnHDcPPVCurcVV2BY0wcszGuUdfixnAeqqEQJ2uBWu29wGp3RZjdDaUjtn8403Nhob55AfZUjpC2Uk4kjHeUl8ev19wKIHlTItNEeJa/jW/qnhpp0WzNEVHIvex30XT7FM9ZkqP/nu8iz+lYpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253510; c=relaxed/relaxed;
	bh=08Nl1PcyUVC47zAKOhdJeZgXLHMWksB/O5wFSs3okY0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=BKh/CqxDw0nJcNLjyBT7Oug1jZAmZIX5cvnqz6dIMm/bHoUSciQwf2SziSFZNXzR3s8qorMs1svYzoypdgSh6XLsIeaSoYqbOqA3kFIRT5X4H9asqMUaVRN8G0AGbzGzxBrAso3sdjga/E1nlEMOASZOAAvvD0uhQC+5SmwwGtlqmHzeOlegJ+FZjPDNfFO6fuXcM8osGUHlJpkQFZqwOlt31bhJPAvJct/q+iQ6eVMlNiGMENj2TYfFejHmPR4w1xL9Nk1gDvp0sfLW07ZFCLsTibB2aqJ8FB9q9DO1NeXsz41uC6Wm56kT4r/FSzI0TqndZMxo7uB1PCyyVi1kzw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sL2oLNnV; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sL2oLNnV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0lV0jCfz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:09 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUau61613305;
	Mon, 14 Dec 2026 13:04:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=08Nl1P
	cyUVC47zAKOhdJeZgXLHMWksB/O5wFSs3okY0=; b=sL2oLNnVksCCYkyWcR1sex
	2r3+/KK7nnmxC/XdS7qSFLezgselOfGtZEomvUF9cxAjkeIq5xlWAnd7LKSueEuH
	vPwd5Jgp8bHENwOCfHr6X/4Zkxwu0UkV3q4ezhjPpDsj/RQUyqje+39oKLcbWa2t
	K6QdiHy4RChkWHGG/9fmwXbdJ8yLa1bfgQrhSePyUciL6lftpDftyGj/QlfG0RxL
	6vqvAiynW5PAmy9jSgcN5dTfJH19/p20aex+ikUBYq8Lekc2fBgHl+C1+xMugUqU
	5rQrGO53c7DMlL9eZib9Fc0ZHtNXB4CWfLkD0bKxvaM0rRQRvKWA29fy8g7abauw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdre4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJO8L083006;
	Mon, 14 Dec 2026 13:04:46 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvd1ra-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4ktc4981538
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:46 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 049E858063;
	Mon, 14 Dec 2026 13:04:46 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 31E6F58061;
	Mon, 14 Dec 2026 13:04:41 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:40 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Anatolij Gustschin <agust@denx.de>, Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Randy Dunlap <rdunlap@infradead.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/mpc52xx: Remove redundant 0x prefix in mpc52xx_pci_setup()
Date: Mon, 14 Dec 2026 18:34:39 +0530
Message-ID: <179725330883.40760.14067955382791034392.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104172829.231857-2-blum@kernel.org>
References: <20261104172829.231857-2-blum@kernel.org>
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
X-Proofpoint-GUID: YQNn-kRxHCwtWTHAENxByGAALmHPnKNh
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fe970 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=LclfTXndaNzHOPvC3mYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX7mR8QNMvi2iK
 CJsXPZJvJGP4KjfbkGaFtNE5wNd8xdz8mehtscWTGybYQVI5JFTMraU6saPtSe14qnFA0tcjddR
 k9cX5UM1/XzwAWVR3Ci459f8GEeeaqk=
X-Proofpoint-ORIG-GUID: 5TP8Un2OdZHYw0H0r_B2gcvg8CR3NlPb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0CACWxASFvu4
 XcoeLNBHzWRf6r4a3iO2mhtUylhJosbO6tEVcrzcOxud/Z+vwEeLBYNt7n+J+28QwsYnoaq73c1
 lZB2H21iPnZXo+lQxGphaogfImuQgA/2egxTyPI8QL8w3UlAdvFK+UuA8tDR6CFQJBHc5p8hYKh
 QGGzX75ju5JMxAc5aCabWBYKnaOfMxk/8km5rRxg0HayPZOhuSQUf2prm+dj24AdIJLyO0o69nc
 lJ9HfEHxGxnEBVvSfAoNO23XYXNgw6aQ3+wl3TLfUKP3BbNFh3oNud2NlS0z6ONSbpyCqdOS5H5
 tE+osybZWBLlZkZvzw6LkPzcEgexfbRCKW2CIJcoJt+f/Fx2iaVeBcJ82e1jdvTwbhqY3TZ05Ky
 U2T7Yef/jhLu+xESTwAwZk7lECha5PulM64ynbhhoOjKPJ9xKRbT5WjO0njvK/+ex9QA3DjF6GE
 rVB8VQUC2GM2myxUcDA==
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

On Wed, 04 Nov 2026 18:28:28 +0100, Thorsten Blum wrote:
> The %pa format specifier already includes the 0x prefix. Remove the
> redundant prefix to avoid printing 0x0x.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/mpc52xx: Remove redundant 0x prefix in mpc52xx_pci_setup()
      https://git.kernel.org/powerpc/c/1a3bfb48fe67436f88704dc51c33c48ed4ff3680

cheers

