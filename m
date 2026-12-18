Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BAF606A33A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 07:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bCMJEXaL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrJtK035zz2ynW;
	Fri, 18 Dec 2026 18:19:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797578344;
	cv=none; b=Ca9WbkCVftP0PHgpgQlwhRel0C13K9jtNh+Lpk1nmVioncjraSd0DzmoERZSGRHStrNlqMNrEPqfizqVLwanGVi7jJ7zH9+uyHCYO50hceYxZ9Wvn/MxJZyopkgbp1p65z0Dswm7uoFpBkhOHabfRvCTn8flCDxVSi5EoV1lgld3k0YhbiYa7Vdt7DTO+yiWahA065ssFhrnHgPlaFicuBSwBOWExpjqwWEGNEuormQi5nyCFQwWPwp1aopp+eeFyVYlsenNyISSvMHR2ckomLckc4pNPYC+zbca5jTIWgaSrLoID+0b5j01OXsJFH8MOZLCU7MXJW2n0AK6XPVntw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797578344; c=relaxed/relaxed;
	bh=fj0wb890unnSMGnd5+B/s2nt8uSF2UH/4dd0wc4Mydo=;
	h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type; b=HPsPkMj2jOf7QVjdSHlEa8wuuF6BpYUgYdmv8NGArsE2VJjXWXymBWAhME7AxyTM2kqjoxdhgfCJXttY9benyVsgs4T0YA26SKJ3YdiZbNP4oG/QcUqaDmy3fa3XTGRu6wWOAdZbRVqCK6PwnSIICOSKpEmVD/Uu10xyBzwKFqGAn80AD6ZOvacRdjWO19Svk1gJ6oRsxPxH8Mcp/aa5KIrd8O97a7kAQ3I9ENB5ZD7UUGnr9bA/sxPMgfxEyQwr7ZCGyqoaNMleVHUf2V82yDmygkYMoJkNcqB2VUjmbJ6lQpyP1ffeA16ir5iQVED/Wr0pdcjhBQzwAxWNzLsY7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bCMJEXaL; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bCMJEXaL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrJtJ0xBsz2yfR
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 18:19:03 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40AKO2791120;
	Fri, 18 Dec 2026 07:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fj0wb8
	90unnSMGnd5+B/s2nt8uSF2UH/4dd0wc4Mydo=; b=bCMJEXaLOw+YujEVAUzY9R
	V0eszXFH7gbXgCGwHMcu6llTJjx62vQq3d9bTWSlYn/Sw0zeePuozURC4+GRXc1u
	IFhq/kjDtjfGZ6kJ4YjJ1TgyIn0IbrQ5GRqDe/RqaYfub+d7u7Vb0X7FQ+cmADqd
	bvnagOvC85pO+maGAOYD9x/hzxwWviz67LMLdbWzII9XhJ1XdrL/a/nrcAdjj6Dp
	iBcCJj5klPBACv/b/YQCc8UVc1ZVCIu875ZgSqQTAS/YS6WJpTpxBm7A15KPOHll
	r/vEa4SD+FgE/vWJV5j5atWSbh6OSX5QXxgIlK0mB/VsXlNp3NNDhDr8QpOou9HA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemymwe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 07:18:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nHmw1366375;
	Fri, 18 Dec 2026 07:18:53 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmw5x8htj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 07:18:53 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI7InO949283448
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 07:18:49 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 63F0A20043;
	Fri, 18 Dec 2026 07:18:49 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B7BC20040;
	Fri, 18 Dec 2026 07:18:46 +0000 (GMT)
Received: from [9.124.209.187] (unknown [9.124.209.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 07:18:46 +0000 (GMT)
Message-ID: <0dc7518a-0003-406e-beff-19c2afed4145@linux.ibm.com>
Date: Fri, 18 Dec 2026 12:48:45 +0530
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
Subject: Re: [PATCH] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Nysal Jan <nysal@linux.ibm.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-kernel@vger.kernel.org
References: <20261218054322.698886-2-srikar@linux.ibm.com>
 <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <eacc7d19-e3cd-4596-99de-1ff8d628491c@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXw8HpDoKQsA3N
 p2zTOYyQadD+hiVuLHPZrw0WQ4RD5DuEqtAOCD9gFztKfiXtc/mm2YFI0zFlZsgE7SvsbpOIpAZ
 6AvJk2Jag+YYoFlc7CyxF4BX4PEQXoQ=
X-Proofpoint-GUID: PE1g9Fr1l1_yPN-xfFNFav1yuww-W_lU
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b24de5e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=AgftHK93LLoC8W9cL9MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iQhdOtB4pGNReLnGHPzQAI6xVeHivxu0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXxY7rulPsJ+b6
 SzCgFsLHMc8tJJNjh1qBEW/2PFN1iXZMMR4PgUAXYwCxBMC7IhN/BWABIdEuzJpFqsvjR5on8Fp
 NhWQIzfzDoQqqPswR3A7rh7lbRzu+wf9NOEJy8O6Tl0+l4iIwRAHPUtK/2BFmXOIl+BxRNio4UT
 4t1lGT8Zql22jU/b0EOj9UqCZDY1ujR3wJ1qhsApaqZJw52XG1BXFL20ci4FCUFMQJBS5RhvRWt
 yoc8M8RNiNZi2gCWeMuATrzyZzSHALvSpl64vdlrEolVA2sOBOUI0KEYXcsNLdYn8MAlwbT5TRr
 mrOsT9ztQX/a5J4uGE2kTtRlt+hNHa0jUU5gYNriSjT8ehgUJr4VhbSbLlWh6Y2dVbCSEwwoLw1
 ANuaORzuS6+cqNlQ79eeEl6PCVnbMXb8mBYEyF6GdFNau4DA1dz/B0uwh0gialMJS/4T+o7WDGM
 4QXK8cn7YP2sUzXnzlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 12:07 PM, Shrikanth Hegde wrote:
> 
> 
> On 12/18/26 11:13 AM, Srikar Dronamraju wrote:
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
> 
> I had seen this code path recently, as i said in this series,
> https://lore.kernel.org/all/20261214104354.200832-1-sshegde@linux.ibm.com/
> 
> 
> 3. powerpc method of finding present CPUs for DLPAR Add/Remove is inefficient.
>     It has cost of O(num_present_cpus * nr_smt_threads), instead it could
>     be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
>     After finding the first cpu, it is always going to range of
>     [first_cpu, first_cpu+nr_smt_threads-1]
> 
> 
> 1. Introduce a new wrapper to get the first_cpu.
> 2. Use the [first_cpu, first_cpu+nr_smt_threads-1] for the loop.
> 
> I think this will simplify the code as well as provide the optimization.
> what do you think?
> 
Roughly something like below. Without the additional checks.
Same idea can be extended to dlpar_offline_cpu, dlpar_online_cpu.

[Completely untested and not seen in detail]

---

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index 1ade9a811157..9be20789a483 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -202,6 +202,19 @@ static int find_cpu_id_range(unsigned int nthreads, int assigned_node,
         return rc;
  }
  
+static unsigned int dlpar_first_cpu(const __be32 *intserv)
+{
+       unsigned int cpu;
+       u32 thread = be32_to_cpu(intserv[0]);
+
+       for_each_present_cpu(cpu) {
+               if (get_hard_smp_processor_id(cpu) == thread)
+                       return cpu;
+       }
+
+       return nr_cpu_ids;
+}
+
  /*
   * Update cpu_present_mask and paca(s) for a new cpu node.  The wrinkle
   * here is that a cpu device node may represent multiple logical cpus
@@ -293,10 +306,9 @@ static int pseries_add_processor(struct device_node *np)
   */
  static void pseries_remove_processor(struct device_node *np)
  {
-       unsigned int cpu;
+       unsigned int cpu, first_cpu;
         int len, nthreads, i;
         const __be32 *intserv;
-       u32 thread;
  
         intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
         if (!intserv)
@@ -305,21 +317,23 @@ static void pseries_remove_processor(struct device_node *np)
         nthreads = len / sizeof(u32);
  
         cpu_maps_update_begin();
+
+       first_cpu = dlpar_first_cpu(intserv);
+       if (first_cpu == nr_cpu_ids) {
+               pr_warn("Could not find cpu to remove with physical id 0x%x\n",
+                       be32_to_cpu(intserv[0]));
+               goto unlock;
+       }
+
         for (i = 0; i < nthreads; i++) {
-               thread = be32_to_cpu(intserv[i]);
-               for_each_present_cpu(cpu) {
-                       if (get_hard_smp_processor_id(cpu) != thread)
-                               continue;
-                       BUG_ON(cpu_online(cpu));
-                       set_cpu_present(cpu, false);
-                       set_hard_smp_processor_id(cpu, -1);
-                       update_numa_cpu_lookup_table(cpu, -1);
-                       break;
-               }
-               if (cpu >= nr_cpu_ids)
-                       printk(KERN_WARNING "Could not find cpu to remove "
-                              "with physical id 0x%x\n", thread);
+               cpu = first_cpu + i;
+               BUG_ON(cpu_online(cpu));
+               set_cpu_present(cpu, false);
+               set_hard_smp_processor_id(cpu, -1);
+               update_numa_cpu_lookup_table(cpu, -1);
         }
+
+unlock:
         cpu_maps_update_done();
  }

