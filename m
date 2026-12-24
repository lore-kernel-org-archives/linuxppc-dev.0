Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC4A606A321
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 13:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VYUBGP5O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw8Qs6CGQz30P3;
	Fri, 25 Dec 2026 00:12:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798117925;
	cv=none; b=gXRA0AN5rpVUUv9ULUnR6iSsWJf/UuGqzsKuVo6zdPRd459nhvyIv1YtoAgoZcYOBiHStI+c2W/OI6OLz6783H8Vr8cJWebBvttJ8eEnZvE8GyvbT3K4Aq+QQD1m/WF26vAMnF+n4UrVOPeVRCqSzcsSOwXThzngQE4cK+lzOuFjU40lPba0/pgNyLQTtcp5QaneD6oz7dkDYBz3N8TnzwUTiov/l7+Funzjc5jPy55Bud9zRTKxD1/FWqmnDRVeMl2FdjJkIeHYuwVZiIYffSidDMsWuUDzF6S7AoiQ/jEw/BYinq2r4K40Lg3iMD9FgalnBpJRRQOI2mW0w4kndw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798117925; c=relaxed/relaxed;
	bh=+xKZd0EkbK4Y9V+5jO63aqnxIYl1HMdjgW11pjBGk4Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=iIBgDrvyCDqp6Iicy6fIkRZKDi3XyJWCGDpmM9ReR9HIz+CvUXumaQDdtg6sMeZmXeHsY+nJd68CkTTY4zDGNJLT10ASz4C+K8GxEfVg0AI9GJsg8cgzdvrvve/H70YFzIawA3KqPDANkgdjNRlGEjfeihnZxsNQjTZ25bPidzOVxnodhMneduP35U0Lz9obebSaAZHB6QyjrUaLT5EL8ja7MPr8uiLPEgva8griUXNbULC6wccoEnNMrGcJmu9Fi77O0dxKk5kizN52WWdF+ao8cu7G6WTLV6Pii/rvx46dn3JOeEnNtsIkGTtp4oCUwAaUsTjhmIyKEWNAb2c7uA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VYUBGP5O; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VYUBGP5O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw8Qr5W7pz2ySm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 00:12:03 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UNq02147416;
	Thu, 24 Dec 2026 13:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+xKZd0
	EkbK4Y9V+5jO63aqnxIYl1HMdjgW11pjBGk4Y=; b=VYUBGP5O+ABx1zWP5kbFm9
	1CkHXRq1r9WajHvB9Gv9NHWncTmZrZDn8oQYcNPwAjbi4gfcM5X4xu5LD7nWET+t
	ZQy7OpJagVVlBfZFiMa/wLHtLEQU1iUtAn1/GWTiGT9yG3x6fQh7yzm+0bRjNzWW
	xhhzorEwjcvvCFLg+4q1bWUzzjRy3JUxqcxN/h+26SOjFELahlvbfyvO6xU9tWIH
	ctadyoX7WFkRMWy73P8TMGWdd0B6YHDZfABqZtBRf2l3nIn4uUDw4/jQSV9jTd+Y
	HPV0ZY0UypkNLspi4g17ZGygQGCzuACjKKildkvvIAk3pb1DZUeKo3Pd3hJXBKQw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5eh81-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 13:11:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD4Gmx3738106;
	Thu, 24 Dec 2026 13:11:47 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtqbqb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 13:11:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BODBhoI30933704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 13:11:43 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA3E120043;
	Thu, 24 Dec 2026 13:11:43 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 59FDB20040;
	Thu, 24 Dec 2026 13:11:41 +0000 (GMT)
Received: from [9.39.24.205] (unknown [9.39.24.205])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 13:11:41 +0000 (GMT)
Message-ID: <5efc2a3e-4a47-46b8-9d97-556fcb1f44af@linux.ibm.com>
Date: Thu, 24 Dec 2026 18:41:39 +0530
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
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: samir <samir@linux.ibm.com>, Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        linux-kernel@vger.kernel.org
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX5n+50y2LpLx/
 TRZSbD0K4mbKCQoUiIbXgUmiB5lhp/XLAYLEt4NXrZexTKXECnmi+TebiR/cbg+Ohkx2yCXTeDj
 Av95ffbOHpBUoZs1f9YeA24XW7H9Au8=
X-Proofpoint-GUID: 1GUga3vrCtaIf8SiUqClxpBP1loGyh2u
X-Proofpoint-ORIG-GUID: Ag7skkm2jm3d_3GucuhrEy1YZ0BlqMWG
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2d1a14 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=c92rfblmAAAA:8 a=pPUeJ8okWmt3am5DzfsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX22z9EOIjnbum
 mPMs56zxXTtqh4XEvyW+nRm9SWUclhMBg+01KVqIEUTx78tmdQwaYScGuVrs8c1ZzW6wk9LbUsi
 SwLZ6RQ9BJ+dbMauX6wKpqO8t+p8+CFyeQZVzmAPwx31Ti9GnUxtuvpgEGy6U721hRPV4demANU
 MpY2agr4aNrLkXfxZU5zhUa+Ij9CO7fKvYAH/fl7nQt6tc9tP0O5OHcqTU6R+P/TLKMVBPyJERd
 AvLe2GijrhDFK8RyOqLex1PWDQHj6ir5q8dj+j57ipBIRwqkcMgrA9iiin4uCpOzW3j55gxkj6V
 0hi0oaavdgiqWKMiKsIfhdXtpc9Xj0bMO8SYsguaBbHxn51bV5MXXTMKc+HQjFkUxssFbx5A9BV
 ygdjmr+HBFf7/72XKdfuj1qN01p7PVPFR/CL+disflTAT9cKumGnnRMK+Nd/s6dgc39BZhjzRxP
 oggWYnHFU2UMr037+YQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240051
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Samir. Thanks for the report.
me and srikar had a discussion on this.

On 12/24/26 4:48 PM, samir wrote:
> Hi Srikar,
> 
> On 19/12/26 8:09 am, Srikar Dronamraju wrote:
>> In pseries DLPAR CPU add and remove paths, finds the logical CPU
>> corresponding to each interrupt server by walking cpu_present_mask.
>> Currently, the lookup starts from the beginning of the mask for every
>> thread.
>>
>> Avoid repeatedly searching from the beginning of cpu_present_mask.
>> Remember the previously matched CPU and use it as the starting point
>> for the next lookup. Use for_each_cpu_wrap() so that the entire
>> cpu_present_mask is still searched if necessary.
>>
>> This reduces repeated traversal of cpu_present_mask while preserving
>> the existing lookup semantics.
>>
>> Also add few changes to maintain consistency like pr_warn instead of
>> printk, check for nr_cpu_ids instead of num_possible_cpus(), return
>> -EINVAL, if property not available.
>>
>> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
>> ---
>> Changes since v1:
>> v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
>> - pseries_add_processor() now returns -EINVAL if property is not
>>    available or or not enough length. (Shrikanth)
>> - Use pr_warn instead of printk for consistency (Shrikanth)
>> - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
>>
>>   arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
>>   1 file changed, 17 insertions(+), 8 deletions(-)
>>
>> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> index 640f52b799ab..7dd44acf9a26 100644
>> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
>> @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
>>       intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>>       if (!intserv)
>> -        return 0;
>> +        return -EINVAL;

As sashiko pointed out here, this is likely the culprit.
Once srikar is back from vacation, he will take a call on the
fix i guess.

https://sashiko.dev/#/patchset/20261219023909.859278-2-srikar%40linux.ibm.com


Does returning -EINVAL when ibm,ppc-interrupt-server#s is absent break
non-CPU device-tree node attachment?

pseries_smp_notifier() calls pseries_add_processor() on every
OF_RECONFIG_ATTACH_NODE event on of_reconfig_chain without checking
device_type.  Returning -EINVAL makes notifier_from_errno() set
NOTIFY_STOP_MASK, aborting downstream notifiers and failing the attach.
In dlpar_cpu_add(), pseries_cpuhp_attach_nodes() attaches sibling cache
nodes in the same changeset as the CPU node.  __of_changeset_apply()
links all of them into /cpus before notifying, so when a cache node
triggers -EINVAL, the nodes are already live in the device tree.
dlpar_cpu_add() then calls dlpar_free_cc_nodes() on those live nodes,
recursively freeing them and walking dn->sibling into pre-existing
/cpus nodes, causing a use-after-free and device-tree corruption while
leaving the added CPUs marked present in cpu_present_mask.
Returning 0 when !of_node_is_type(np, "cpu") before validating
ibm,ppc-interrupt-server#s (or keeping return 0 when !intserv) would
avoid breaking non-CPU node attachments.


A proper fix maybe not to call pseries_add_processor for non-cpu type of nodes.
or bail out early for non-cpu types. But that needs more investigation
and out of the scope for this series.

