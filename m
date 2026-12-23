Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34555606A336
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 04:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=amReVhgm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvKSx6fGHz30VQ;
	Wed, 23 Dec 2026 15:56:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798001761;
	cv=none; b=R+/IYtM6SdK5c5ZNDHj63QuyZdVWEqF1ja4YNdzp9GpSbuFQ0nkVqreDeBiMTNuouYMxcs4k/sV00vUXBj80qky1BVsz6vsi4nFoQQ4SF1GGFnlw+pjrkKcZxUxS0VJpma9e17j1nBtqexJaWLA+B12XJYvyoXvThG/Z3qwfdUeyLman5Tp4CKvACXm6FLB4pWYze7OyksaMf6nfzt4zRmn/Y9eGZ/Z6bbS6k5eRRMs3xLUbw7JdIdV/Gx+AaGGIv2LRyBE2uT2X79Sp/TcDS7Y/9L7nkX0dEQqA5s08g/scbE5reQtcbWvilRKkxkLT/121X1smenf/tNbloYgZAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798001761; c=relaxed/relaxed;
	bh=OQvKg5dTvUfpDgtgTaNXqJWs/nYoZ/r0vC5isC12gK8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=AoWk2oBETi8auSbGIYadWfnsaXaeWmojB571yJgf6VUJmIt9wybsy6mJHlGBxrXAZxBSDJs+IrcDg07oHyhvTndd73Udk5y09a0z3wi2gPSRFXkan+miKnITqLcO3A2c1DRc2414OkmLLszQeX+YcDgpNv2T4cUhJDMMoznRaFChWAh4XfJh7InqYs5omBuTKlNXSqFL6JFhfsm1suxAJzTuvMRh9R4N8ZcjgZPmEei/1kqifHXUT4HBL19Fhu50UF+jYM54/wlLgtTTsOsqfiD4khNfBqleZ+gVVYwGKn0PeQPdVhfIZ1Do1QrE5NZGJeFo+V2HewOtm9wNaxN9xw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=amReVhgm; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=amReVhgm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvKSx1nPBz30VL
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 15:56:01 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN428YG2377069;
	Wed, 23 Dec 2026 04:55:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=OQvKg5
	dTvUfpDgtgTaNXqJWs/nYoZ/r0vC5isC12gK8=; b=amReVhgmnoz4Or6mod4RLc
	0B+/nokfunaEk+bAfkKvJZrEHadlacqot/+t+aC2BLsuOmuAdYb/FbPDL0ERbvDi
	kOzMXZHkNFSqFwellTUO3ofCxVk4SQGlKDmARb9Dk0BpZ470wXyR06FcxQu+G9EI
	J0t8/qfnD8F/m80s2XC4xXnXBI9+MYSpGrpY5MmhEUgyxRSTP7GDhCPALMniWDv3
	lz3R5wXjJWWfh5xVzF69A7UVEGMXwe2hrKTiX/aKd7+gMHARfXJrZisddSwZ1W6y
	O5A189KkmopySCN55oWM9FONhZ10r7LBG+ExckisLKTxv/9C7tgH+iq06hUpcDHg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefn3vq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:55:51 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44UxF2869150;
	Wed, 23 Dec 2026 04:55:50 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh36e6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:55:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4tj7x44564952
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:55:45 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D02F020043;
	Wed, 23 Dec 2026 04:55:45 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B695C20040;
	Wed, 23 Dec 2026 04:55:33 +0000 (GMT)
Received: from [9.124.210.231] (unknown [9.124.210.231])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 04:55:33 +0000 (GMT)
Message-ID: <809857ef-5784-40e1-9b8b-2ec514d82729@linux.ibm.com>
Date: Wed, 23 Dec 2026 10:25:32 +0530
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
Subject: Re: [PATCH 11/11] powerpc/eeh: Remove unused eeh_addr_cache_print
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-12-sshegde@linux.ibm.com>
 <aytM0ZOTg9ARlS39@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <aytM0ZOTg9ARlS39@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2b5457 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=5yjWs7PDke-OSPS_SKIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: JgGQse0_4-T6jNWgh4enzowpppFP_Uy3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX9uPhpi/WiS/j
 Rn4OpIgundfqiCne34OA2UdW5P8AD1pmzKiWYb4yFhVBaEwYqWnC0xPfrQjzM5pyvihfe1wU0+r
 doidxlJGCwhxQuwgH8UrORbIxFL/PQp8GDQaeMOQjEzKs7wx45jScvSiOdKhwfmUi27xuEZUtEm
 X8QVQ8XofWeMfFhIc/sYHeTp+Oim+VnwaPd8VGl4m5QHHXxqchRZjz6cZcY9HnmD8UWbrXwgzb8
 Uo6xgBqaJ/l+BKAH2E3JTe7L7lpYmOF5zAxLHw2iLjZbfQfWZnHGHXq162/hCAZfXGOUmg+OCis
 EElMzqTiih8cyDWqK0RLAYwFP92h73IW0F5o8mPTHqHZvZ2HQUijPR6sPL8A3fdNOqrx4UeE+K9
 JOVWh4m4NGZtFipbh5cYzVzBP7bU+IZkBc8UHdZTHRPdTjeNA7U84AR09uFoF9p2924VeT6hdDI
 gpbUR9zXKNBqdnGwgXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX5IHPD0kkySsH
 eqJ839MJoXK7cMsp0j2VeOPY1so4+qXRW1FWOsFwc9/MMamBQzXbf+Lm34ViXnfcQE4ZUvbAJdG
 S+JPBgzz9fpdgy8XWjaIJisG0MX9mKY=
X-Proofpoint-GUID: t3tXAQU1QVB8OSYSoQUGwrY49BJD3ed0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230015
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/26 9:53 AM, Srikar Dronamraju wrote:
> * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:26]:
> 
>> eeh_addr_cache_print() is a debugging helper that prints the
>> contents of the EEH address cache.
>>
>> eeh_addr_cache_show exists to print based on the debugfs eeh_addr_cache.
>> One can write the similar code if really needed for debugging.
> 
> Since its anyway in #ifdef DEBUG, which is not enabled, may be it was left
> around as a quick helper for debugging whenever required.
> 
> While keeping it around, may help to reuse it quickly, it may have broken
> code too since it never gets compiled.
> 
if anyone needs to print it, they can refer to eeh_addr_cache_show and write their
own API.

