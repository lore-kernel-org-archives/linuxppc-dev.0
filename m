Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A45606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FI1YYGgZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp6Wd1rwwz2yjn;
	Tue, 15 Dec 2026 04:25:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797269117;
	cv=none; b=mJKfLBDx6/S1XP4+tRGZKYGvKZmIY7e4ekvFSGIQCTfqRRUV4WkDMiIU4pZ0CGucqW2Y/xg02ejcxFwnSIy6QyPZvNocifhVRwRVjWH9fafjhdI8RCVtBHO6WSFWFZgxTqmWdsRG9IKkfIk/4oZ5lgcoA2LSnU0IUlTIfD9yfInrgtgC0maZOezXITI/shl/IQXF89DrtlMANcr5mCYSoWC20weAhXIJqHdZMx+jSN6/c8Tr6mPmPhDH8ll9mI3l0hXmJ521kOafJq+Jk/zVX+6GLt06d4pU11DAuZClJzwc0E0LwJqCizftiRm9p3XbWsvP2GxARmTX7ucPqhI1Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797269117; c=relaxed/relaxed;
	bh=5GsqZloX0uN7Hf2+5uoLpXrvhfzQXsyL8f9PYYXuJD4=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=g4ckOeTkNie6Z/5VsD4kxPtosMTg4TNeOK+DrL5qPvl3dAiI3m9bzcjVPWiEcEsKGVblm3or4OH4f1z4e8P1RxrQdIg32B1bWdVpVCwRgGAzEwQ3I+I1TIXwq/5LVhcVmJPL0ZnYpycKXdIXSFi+3O5rgIDlbZkSPGurlkdj4Q5JZi+BfoPQ1PYbMq4otQTWeUy1BCzpaZ3tAPSjK/Cdshfb7/XEhZqi0E8WjtFU4iTOl8p5rcoA08U/GJ25ECuQk6Px7JTsFkUc5i7rf59lI9GBeuVBvgW+3u5ARzXBACPCqupnIbKEY8korR34VKUjuHTIojwNSOSgJNOzSvWz2A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FI1YYGgZ; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=tyreld@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FI1YYGgZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=tyreld@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp6Wc0CQyz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 04:25:15 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUMwc860167;
	Mon, 14 Dec 2026 17:24:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5GsqZl
	oX0uN7Hf2+5uoLpXrvhfzQXsyL8f9PYYXuJD4=; b=FI1YYGgZrpTOyRFAzUGz0v
	+n4edts6CJTHYGQ/XCyPOayF1BYvJITbEPkFmCRLBJXsQujcSVL92SZTBh/jkKWD
	UPwOL9ai+VxPiw1XlEBs2Trv8lkQJYWd6MUdrVPhHKb93g8SpH68RCWz8qqtMLdC
	IgyU/PB+wSohR76eR2D+sCXPQD/Fv8T3uDDIGv+48UmFa7JA4kB5FJgLbN6eB7QC
	9ka8lA0I+mLbUAtPVNUHkcdC7coyytCMa3KCtOfM0RNunZKEO003TbN0aKc3H+GM
	5y8nIa4KJh4XMTIAwnOYqSz0qbJU51Gz4YKv+w9ocnS3+0q9GeM5BLr0THdcuUbw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfj32e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:24:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJYZ82587903;
	Mon, 14 Dec 2026 17:24:58 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjnwq0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:24:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEHOuUZ55968078
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 17:24:56 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7FE4A58054;
	Mon, 14 Dec 2026 17:24:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5CC4D5805C;
	Mon, 14 Dec 2026 17:24:55 +0000 (GMT)
Received: from [9.61.46.60] (unknown [9.61.46.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 17:24:55 +0000 (GMT)
Message-ID: <e9fe43fe-ceec-4655-af66-12580eebfa20@linux.ibm.com>
Date: Mon, 14 Dec 2026 09:24:54 -0800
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
Subject: Re: [PATCH] scsi: ibmvfc: restrict trace attribute to root
To: Raman Singh <raman13@linux.ibm.com>,
        "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani
 <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
References: <20261209114744.281053-1-raman13@linux.ibm.com>
Content-Language: en-US
From: Tyrel Datwyler <tyreld@linux.ibm.com>
In-Reply-To: <20261209114744.281053-1-raman13@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: rzKmI6f50LTOZxJUAyEnxGF_700wT49f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7BF6h08TuV8d
 eXzf0exv5w6HFm6gKItrcTBiMSsdkmaQsASUEsGSuAheGkqzD2wLSQrZE8XzXNmAbwMLDKpGWO4
 6UBzX8Ds0jrLU9EOJo4VMomACWqT0QM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX0RKbMh9m2F1h
 I13bh4Xts1+6v07z0BJmAl81ru8oTu1e52dtqYprooItdyA4TEsjO2NRVpKkxkg/JlXueHqPnhl
 Z+sy3kE9Rku9j7oi9K18vTdJk4kcVc7f3vI2A6elLAP1LOTvTUhyJItpnAOq0G5S3TUw3iWnJ99
 KqKJ+HqyB3PSNLh8ZSU8YfSiwv8EGHK7QbiGSdIg27Ht8grPLQ7SRgk8x11Xva8QiWH8IffrjU5
 ZlHi4JaZBopTf5d3E/JMkzsSlEwkD0EeFBJ2bVxF4CKF9OL3xufY37tSHvTq7912eWG6BeZLRsd
 PoXnK9pLbadtwNl9wDIyZmjUGx8vQ/81uRsNbuCefQf/DfCcoQwRh1JIonVMz0HTsKC7aCog1W0
 E0QNafKMPR7qV7Kl/tVLQmzhPRUi+QbN2xsbug9uMKuWgCxn0AMyT/1rwOyaiIP3N4fNOd4JzW8
 F9U4tuyKpnAYvcu+bnA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b20266a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=3wlks7jEU9PkpOD9rnEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 4tJxoXnqHR3IoT5mHxUnIGpoXW8dDkBT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 3:47 AM, Raman Singh wrote:
> The ibmvfc driver exposes its internal trace buffer through the sysfs
> binary attribute /sys/class/scsi_host/host*/trace. The attribute is
> created with mode S_IRUGO (0444), so any local user can read it.
> 
> Each entry in the buffer is a struct ibmvfc_trace_entry, and the first
> member at offset 0 is the raw struct ibmvfc_event *evt pointer. Reading
> the file therefore hands unprivileged users 64-bit kernel virtual
> addresses. Disclosing these addresses weakens KASLR and makes other
> kernel exploits easier.
> 
> This can be reproduced by reading the file as an unprivileged user:
> 
>   $ stat -c "%a" /sys/class/scsi_host/host*/trace
>   444
>   $ su -s /bin/sh nobody -c "head -c 16 /sys/class/scsi_host/host1/trace"
>   <binary data containing kernel pointers>
> 
> The trace buffer is a debugging aid meant for developers and
> administrators, so there is no need for unprivileged access.
> 
> Change the mode of ibmvfc_trace_attr from S_IRUGO to 0400 (S_IRUSR) so
> that only root can read it. With this change the read above fails with
> "Permission denied".
> 
> Tested-by: Maram Srimannarayana Murthy <msmurthy@linux.ibm.com>
> Signed-off-by: Raman Singh <raman13@linux.ibm.com>
Acked-by: Tyrel Datwyler <tyreld@linux.ibm.com>

