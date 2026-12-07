Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7CE606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=INBfidkr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjYWn4F30z2yDm;
	Mon, 07 Dec 2026 18:24:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796628277;
	cv=none; b=hfrFVIPGTtbfCKjzfce610H2gYkRI6zucSKsuye555g1m8yF+5+M1usXsFAyHuJkwWO5js1jnVnqSxZMRJXXfKeq02Z7t0+07UGxhlXyOfoEYf3t2TTJIt8uD5NzSjfRU31MV1kEAm6Ra+Ish1uVi+GrbbxpocAHG1ZspNXkFtBx6x5gayuNxVyedTdAHomg1QNzwV/0qvqyStRS3vFTj3QYigmiRHuNBQU/rf0rTYveyGJJmedfnTMyYfvBfi4uU2dqEcmP3gn5cRRf/pIR1yDuwRLcpoBr4Q6yb4g+KuU7mXM3TzARLOVHG/N4fWgEK1JxkdatoMXEKZ0gzgeYpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796628277; c=relaxed/relaxed;
	bh=eQR/Y5+Dra9mkg1lBMNsU6ecLLdMryRIJevd8jqjq4Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=nVqMx50QdJbMn7zCZDpUZmE4Q2Q/Ysow97QWbgCBCqDel7WqttuK64XO7ThaXET+u81EOsPar478CR/30Z3bgRG684gw9bn7Vn/E2UHI82hsE4nspVxrxiRdZ8NWBYxSGj5T0lQ2XEob0MCUF93KHfyfv/WYuxyMQZ6XAIF9NIeWwrxt9Fqsd22nFWod62pgwLu8nLH1VYeBXvlJYyL7uGRXbEyrgpYKPfq3O+kamF1Y61XGNlTTBfRADEhlx5CB/xZWkfOauKreTaEwH7w4Pw0PBRIT9fS3dr7b8Mf8jHc+FpO2bSuwlxZwWlCu+KqE4uwP9/9rZbtb+aIWTOP27Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=INBfidkr; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=INBfidkr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjYWm4h5sz2y7r
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:24:36 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770FM0209478;
	Mon, 7 Dec 2026 07:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eQR/Y5
	+Dra9mkg1lBMNsU6ecLLdMryRIJevd8jqjq4Y=; b=INBfidkr7QRXZfiRm8fXUC
	X47RnggW+L2AEowLgo1NzSsDOJ4fKF2clzRPKzJZ4C/zkJD90DRs4gYZngmLobhx
	OUp4GXVwDXKYECaDcgPVQW9xRCas6Vtcy94DJziNOCUI8i+Oziv1DQjA1RRCJaFC
	vjUfxpThdHY5jMMvtsRWQHMt323zeMyd6/VbYorqkQarGcpIt8WE0xlLY8Hpy3QM
	2Y8F30EEEb7XGk7dDX+eIkcSa9cZy6wl38XA1C8Q91bl3ZfNvjAlOU7GC1pCrvQQ
	7TOcySzlEd1vdEeBZubuae9J9sGWWam46kiRaU2Ujp8yVbOh6XocoOAWleOQppNQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7csys-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 07:23:29 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nIlb2034500;
	Mon, 7 Dec 2026 07:23:28 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpm94f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 07:23:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B77NOQd46596596
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 07:23:24 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C6A220043;
	Mon,  7 Dec 2026 07:23:24 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5DE2C20040;
	Mon,  7 Dec 2026 07:23:16 +0000 (GMT)
Received: from [9.39.24.68] (unknown [9.39.24.68])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 07:23:16 +0000 (GMT)
Message-ID: <4237c0e0-0fc3-45c8-a91e-45c85ca4843d@linux.ibm.com>
Date: Mon, 7 Dec 2026 12:53:15 +0530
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
Subject: Re: [RFC PATCH v3 06/13] powerpc/setup: Initialize sbm topology based
 on coregroup / NUMA topology
To: K Prateek Nayak <kprateek.nayak@amd.com>,
        Peter Zijlstra <peterz@infradead.org>,
        Thomas Gleixner <tglx@kernel.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Vaidyanathan Srinivasan <svaidy@linux.ibm.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>, Chen Yu <yu.c.chen@intel.com>,
        Tim Chen <tim.c.chen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>,
        Juri Lelli <juri.lelli@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-s390@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org,
        loongarch@lists.linux.dev, driver-core@lists.linux.dev
References: <20261001192849.74788-1-kprateek.nayak@amd.com>
 <20261001192849.74788-7-kprateek.nayak@amd.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261001192849.74788-7-kprateek.nayak@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX2CRRifpan8Rh
 Pg/eFbLt9rUGLR5eWTfw7V/vb7KxvrJajQ9fkWc2Uj252HQ2rKc3++muHn9V+xuVSSGMAlh/CVX
 /vnzVW0pE9Mn/N/z5othDXtN0AVg/JV7+2j3KiJY0+FjcJo6h5w0sgUgoQM875NmEFJ8MLGKOZ8
 kdy2IL/iILseM6T16azrO+26Dmqs5XmWDN+x+6D8gfNumzg4p2HnpBVhZ41g1wPDOlGthRvRXgL
 NgzM+1a2PV9BpLVP+yMUHUq+Yqp9tgXoC9l5SNwTTKdmSGwnzVoULBUOaHu7Z4X8poLYU+OX6y5
 M/Q1i5BvZiPk3OnTvlKeDnWuqNAbFhXKMfVcwsoTulfoZBIPTJxYQbNm9eYFrRWxl3MWAXgAcag
 fIQmelf7VyHfdXpu3uuV+pak4E1V8jtpBj9Q5jn68h00IAtgX/crTlaT3lj6vfoiqnY37RAb66x
 YUdISUP1iHjIMgxF9cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX7xg/jKbAYRTj
 ahQHeFu7bVdR2t9D/P26fBsBIna+DAxc4zb56iDKJwxhbP9YrGOTgxNiq/KQxSbJc37pSTDQgWE
 Z3fWTBdE7rOJ4KdF5KGtcDlUg0LCxRA=
X-Proofpoint-GUID: fP3VmTnqegcHUoTry1YttatZ1oq662gC
X-Proofpoint-ORIG-GUID: GgRLtKAYfFot-oiAfwOeZ3oMPeKqO14Q
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b165ef2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=jJrOw3FHAAAA:8
 a=kNdJqdetL5yr_ruLju0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070017
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi. Sorry for the delayed response.

Regarding the LPC discussion we had that powerpc being weird.
https://youtu.be/Fn3kbVlcSjQ?t=463

That issue of node id can change at runtime is specific to powerVM implementation.
It doesn't exist in baremetal powerPC (powerNV). A powerVM is still a virtualized
environment. Similar to QEMU. The difference being in QEMU full topology is
presented at boot and if hypervisor ends up changing anything underneath guest will
not react. In powerVM when that node id changes during DLPAR it is being handled to
optimize the userspace allocation while taking a hit on kernel data structure allocated
at boot for all possible CPUs.  I believe it done since userspace allocation/dynamic
kernel allocation of memory can use the new mapping to get the local memory, which
usage usually far exceed that of kernel boot time allocations.
But I don't know by how much, since those evaluations done predates me.

On 10/2/26 12:58 AM, K Prateek Nayak wrote:
> Initialize sparsebitmap (sbm) topology based on the coregroup
> information. Each coregorup gets its own sparsemask leaf.
> 
> pSeries and memory hotplug are interesting since a hotplug can place a
> newly added CPU on any online node. This requires special care to allow
> estimating bitmask size considering the worst case scenarios - each CPU
> onlined is on a separate node, and this is a new N_CPU node.
>

This is true for DLPAR CPU Add of new CPU. It can come up in any online node.

So strategy of placing all the non-present CPUs at boot into one leaf may be
reasonable choice since DLPAR is not too frequent IIUC.

The numbers that I had shared in the earlier thread were from the system where
present == possible. So large number of sbm leaf traversal is likely a different
problem as we had discussed.

> Platform may enforce a stricter standards for the CPUs being online and
> what nodes they can be mapped to but the current implementations makes
> no assumptions and considers each CPU can be onlined on a unique node.
> 
> pSeries systems that can hotplug CPUs (detected using smp_ops) use the
> NUMA topology instead for sbm initialization. arch_sbm_cpu_instance_id()
> on these systems use cpu_to_node() mappings to match CPUs to sbm
> instances.
> 
> XXX: This requires further optimizations to shorten sparsemask
> traversals by keeping the number of leaf nodes to a minimum. If there
> are nuances I'm not aware of, please reach out.
> 

