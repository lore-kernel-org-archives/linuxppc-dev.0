Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A444606A336
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 04:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AI+IZnTW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvKNs66Nqz2yqN;
	Wed, 23 Dec 2026 15:52:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798001549;
	cv=none; b=ISKsEk5ovLMI41TJMyjVhBkp6l+jSo0KSCsUfCMS7blk+RHxmyQAOle7wNZG7fyHmAHsJkmO0l4Tf+pVampXzGVKis+k8Ld8oT8voB/uAW2Ob2QG+SR99TXeKa1SPKJdDHaWh35tHKByMchADUGgM+woHcAbmLGIg3D1eHl0c/EvJogK0LUdh0JNshRjXvjr9hg1CcjmAKDsrj3zdpGjQamaAqXhiXZObIcnsz6WweY9bs3nWsoysBa0p6u2yipCClXlj2CPM7RKYv+yMSQ+4uPo4NpHYVY4g8ca+A/QbGzfFvZLOI8k+X4o36HS36lUEVigOMgJQWR0r/1/KHQyMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798001549; c=relaxed/relaxed;
	bh=CWk3R3EBBiI5mHxWhlLr5TDcPcg+gfPIJ5Z6OcWhLJc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PLr+PoCic9olH01BJRN3FnZTnpJkcJ9Np4fAxhmRCaf0uKbm+4ljSf9T9wtwQUFrmH6qtSwLTqqvhP3M82b8yplul0b0ZoHuzKb3EI1AWZE09510+z20Y5IYMnJ+bnAE6ae41nmoe+zQRcTyy/5Ydl8bxtkIcbgZH8IPEm/60Kdhbjx+wgRSsyvjVaIZuQ3JpKs8haeiNSd3FANI1WoK88M0IjPXvTRVNrBR2ceJVrbxUtdtAz+TK9vwkZzYbluxITZsGzmJZ+6QfpuIcSZGziSvUUYFSdVZPRhdjRdblM5BlOXdFA+ub0NGxj9s6Pre7+StjkeY1OjgHdPrOR1cAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AI+IZnTW; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AI+IZnTW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvKNs1S88z2yl0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 15:52:28 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41eAc2375781;
	Wed, 23 Dec 2026 04:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CWk3R3
	EBBiI5mHxWhlLr5TDcPcg+gfPIJ5Z6OcWhLJc=; b=AI+IZnTWHGWjlV0cM8HyDc
	2i0QnHiI5PKyGqeopLiB3H/IidwE6wkOPTzxncgK+gybH21ywrmnkcClzKwBY2Cq
	TguaM2e3H2N98Y4dPXS8FqexaEly+m1NOBI/53N1CJOBIZU9YmKnKDy61s3JRDIX
	JlBYTaGZDk0HZXy5g24bwD9Ycn/I9l+Wl/stNj2Re4M+HrhJeA70AoZlrfrSbC4L
	Fv2FB9m/hNdoZp90rakr8em4sJfNWpf9cjUx+Hs9SAwy7TXBVeE7kDbTlfT7u/Hs
	Edo9WkJJQRKQUD69t4wsYHBWRiKE9ZegdsiRiyUL6RfAJiFGtrWdLdk4wxzdo5VA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefn3nw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:52:15 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44JKw1010505;
	Wed, 23 Dec 2026 04:52:14 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvka6r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 04:52:14 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN4qAs56619418
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 04:52:10 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0648520043;
	Wed, 23 Dec 2026 04:52:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F276220040;
	Wed, 23 Dec 2026 04:52:07 +0000 (GMT)
Received: from [9.124.210.231] (unknown [9.124.210.231])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 04:52:07 +0000 (GMT)
Message-ID: <31ce3d2a-fa4f-432f-a454-acb87b9e155b@linux.ibm.com>
Date: Wed, 23 Dec 2026 10:22:07 +0530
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
Subject: Re: [PATCH 02/11] powerpc/sysfs: Remove stale smt-snooze-delay=
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        powerpc-utils-devel@googlegroups.com
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        christophe.leroy@csgroup.eu, linux-kernel@vger.kernel.org,
        ritesh.list@gmail.com, npiggin@gmail.com, mpe@ellerman.id.au
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
 <20261222133726.206675-3-sshegde@linux.ibm.com>
 <aytKJgV7NOx1e-_9@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <aytKJgV7NOx1e-_9@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2b537f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=vqB6OSO0NGtmVSHN0SQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: _M6s_4jLUutJIz7BZbYWRutbsPwKUUy0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX8syw5d/iXh3L
 +vqjBp3WDG4K675Zlzz47Q7voCHtUrjAgI6v43PEgrFUt/8T0HIeDfT02UlubhgvAJbm/KUiJ9N
 snD46Q9UzdItMme5zcpy71HZyQgRO6qK3JZHIYirXSNpWNnJSeQ7ASBXOwwcvKy048lD113B3+y
 0GstRuUz+mmdgobEWE6KcqYX6dRlFFTtXxe4QTb+IPjyB/V2SSUbGNRqr1eGDp8wDL3Q3CJ/SXf
 H0GSNPotBSaf2ic+fF554mE7kneDXkhdAkWxIdpVMj6yxIufZ7ed3O9K74Z9MD3rHtfoXmTypz0
 W77M97v700TI/IqOYZfYrdyXAG9oyARMMZLVA26Setr3piWtsU4qYM0xezPBpHA59SMRXIwOc+Y
 sm0FAdn9XyuYFn+9PVyq2/Y/nD1ZOo96NWkfjBbw+vIj7VKDqdL39HO0C4dqAo5N6JHNanHj8rp
 j/HM1Ak7/5eH/ltpgmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNSBTYWx0ZWRfX91pf6FaGjK8p
 n250BV+nWIaihNj+4HszkcIopSj4PdLOfWfOLXZMEvXMA3mguUs7g+4YR+U+yN1Dr+5mFnb1off
 YulW4on7W/924yS1SIOh/XmYHkY/NDE=
X-Proofpoint-GUID: p0Ruabx6BjAavrxwq23wyqa3pM7NMthD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230015
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Let me cc power-utils mailing list too.

On 12/23/26 9:42 AM, Srikar Dronamraju wrote:
> * Shrikanth Hegde <sshegde@linux.ibm.com> [2026-12-22 19:07:17]:
> 
>> The SMT snooze delay has not been functional since commit
>> 3fa8cad82b94 ("powerpc/pseries/cpuidle: smt-snooze-delay cleanup").
>>
>> The sysfs attribute currently returns a fixed value of 100 on reads
>> and ignores writes, while the kernel command-line parameter has no
>> effect.
>>
>> power-utils too have deprecated the support with commit
>> c788e48 ("ppc64_cpu: Remove smt_snooze_delay"). That was the only user
>> of it.
>>
> 
> What would happen for users who may have a power-utils which is older and
> doesn't have the said commit but want to try a newer kernel(with your
> changes)
> 
> 


Yes, looking at diff c788e48, older versions of powerpc-utils would print an
error when trying to retrieve smt_snooze_delay.

-       if (!sysattr_is_readable("smt_snooze_delay")) {
-               perror("Cannot retrieve smt snooze delay");
-               return -2;
-       }


However, the failure is non-fatal in set_smt_state().
The code sets update_ssd = 0 and continues with the SMT operation.

-       rc = get_smt_snooze_delay(&ssd, &inconsistent);
-       if (rc)
-               update_ssd = 0;
-
         for (i = 0; i < threads_in_system; i += threads_per_cpu) {
                 /* Online means any thread on this core running, so check all
                  * threads in the core, not just the first. */
@@ -343,9 +316,6 @@ static int set_smt_state(int smt_state)
                 }
         }
  
-       if (update_ssd)
-               set_smt_snooze_delay(ssd);


So while older versions may print a warning, their SMT operations should continue to work.

The snooze delay itself has had no effect since 2014,
and powerpc-utils removed support for it in 2020.

So, given how long it has been, I guess we are good for removal. No?

