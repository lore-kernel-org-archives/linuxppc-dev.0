Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33528606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SADsQl6l
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdPGK6bvXz2xL5;
	Mon, 30 Nov 2026 23:58:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796043513;
	cv=none; b=djnFSUIF2n8rVIugpUYjU6DdMazFFKUuE6Za3445rhHs/JCWvyCeTOS8FhbAQmx3CvZheV6GgVco6pyp+nZFwaNyYYshR9r1ReJ0RoMo66AM//sRNZv8yie2vM0uBT03QGby3alRWZ5HLBsfY+O7coM/FQpSUdbGGAcGOBTfFYrTqx9Qil/LYUusetYxs1P9CDy31iFcjhy49vhELIcQGa/SpCWE9ohFZ6ahxMyT9bJhCG/DXQV12baJrnQLktfJ4Okac4B/rLlcjWq66wGZPsySWsaFNKXz3qBVCDobe1kUAigM3fTsThTB+9R2Di0xIHSH5Phln6j88nlcAgXOIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796043513; c=relaxed/relaxed;
	bh=xcr1Rxk04booDzGvlJfDjkF2YkoU+HIW5M1aKJhxgJI=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=X23fFrDC9qrE+c5+pZamG0O2fkPIrSJLHw2H5Ta0QIPDmddS/l1vf8ycJiMoEgcm1XtAWvRDoB+QvLj71KbKDD0gfkcJyG3TxL3Pq4feXy0Zanoe+s2AUMV2vEGcs4DIAj3/Z2VJYsMh+intQh3VLylOQOsnnlXuWmrB6MDLKS12KWfceF3jeXpMjwjcE4urqZyrJTVW8mm43+R9nmQJqs+zmBfRl4Dn5vc2HE8lJ3Wkehtd7He7V9gvgpmlJOgOrOIlm29kGF5sCxJPFJv7wc9l1hQIK0/yZ8IkTPc4doyvEMVRQVhwUqv8+ZpcVndsZjjVmvkIJpzA6EXprYgbfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SADsQl6l; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SADsQl6l;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdPGK15kbz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:58:32 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YYpP2931625;
	Mon, 30 Nov 2026 12:58:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xcr1Rx
	k04booDzGvlJfDjkF2YkoU+HIW5M1aKJhxgJI=; b=SADsQl6lzEUcYJPEtS/lk5
	VGKEsNukyYr0Q+Ttooxy5LClARCNPy4cS+Z79gpJB4AInRo0pYq1bvP+wixW3IaA
	XBEQ2CHqsn79V/9YKv0pqt4t5Zbfr5/xXsj3PUcsvbcHBq7c90x2wZCL67MOpWVZ
	gPWWqyfoVfen1C3VyS/FX94VDrILUw2KJc8q35LBGBtPX8av9YESvNQMAPjBQm0n
	MuVvnW4TtoMfLfWK5NRAyjD3bAI2bA10wKY3XxS1RBmQDxsplfENRsY103vM7FEd
	BBCxQEqkw0P6AGYmaK9NesN3QzqVA3L6Xl4RZQvDyQ5pqaRsH7lkfLN3kHc9LA5g
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3qum2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:58:16 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YTSP2857321;
	Mon, 30 Nov 2026 12:58:15 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggcred-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:58:15 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCw9Q751773842
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:58:10 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CF69A20049;
	Mon, 30 Nov 2026 12:58:09 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CDDA22004E;
	Mon, 30 Nov 2026 12:58:07 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.208.233])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 12:58:07 +0000 (GMT)
Content-Type: text/plain;
	charset=utf-8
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH v3] powerpc/perf: vpa-dtl: fix resource leak on allocation
 failure
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261128143029.15262-1-mdshahid03@gmail.com>
Date: Mon, 30 Nov 2026 18:27:55 +0530
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        kjain@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <867E48FB-178B-4574-BB64-DA27A3C54F1D@linux.ibm.com>
References: <20261128143029.15262-1-mdshahid03@gmail.com>
To: mdshahid03@gmail.com
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX05BeOyLTwkuF
 Mn7V2otAOiRthFVuB5apPNUfA9MCyXl6xeKue6RvVZ6P0GHAAd2GfhsH1B1XQAqTZYoI4JY819J
 WFL4rm8SxXMgH0JBSMmu0GDRtYhyzrA=
X-Proofpoint-ORIG-GUID: GUYtwfSIYQUqfdMWrVDBn3M_m2NddEcX
X-Proofpoint-GUID: bWpeGbU99osnbh-eGEAze8M2JDlHAAd8
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0d72e8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=HDrpvsuVZwiWwm_kAooA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX4+NQHRzNe3Zf
 bGVQYtOj3M9eM9Ijufll8+0MggKO+4d9PS28yXNoZjESzN2RhAkBOVSxY//6cohKxSBx36UGSBg
 OLeXrG57gMtqbyShjsrwp3PZi2BvQia9OPM0cgOvXGQ0mUaPtqKEIdRbHxxnLZlB2iI8N5dJCIr
 BtpkT80YDlGRwc/gy1fU8f6h2LbM4bZsFkeGmIAJbkmd5qxSpw3fTl00+zbx5Mh6cv1AWVKdLUj
 5r3npEYW5t3ijkMTOwp/LkezvBC5rCoiH8Xqd3sXA04LhL3vm17JVBjoybpUfQzFI1XOqVRJJUv
 NIuT9hpha8Dd0KTm0Y8VaAwn9Z8wlhxruf1Y9M8w2Csf7DhSqh8Ye9wz5DfR0WF/dE7eNT7WpQ2
 jZAHI+crEB+MI/O8aXhlvy2q4w6tnb180+vtAeTEBqVsHk13WPJwwKTPA1QW56w+CRoHvYO3LkP
 26ogQoO/+UldnaW8ltA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 28 Nov 2026, at 8:00=E2=80=AFPM, mdshahid03@gmail.com wrote:
>=20
> From: Mohammad Shahid <mdshahid03@gmail.com>
>=20
> vpa_dtl_event_init() allocates the DTL buffer while holding
> dtl_global_lock. Move the allocation before acquiring the spinlock
> to avoid performing memory allocation while holding a spinlock.
>=20
> Since the buffer is allocated before acquiring dtl_access_lock
> allocation failure can be returned directly without releasing the
> semaphore.
>=20
> Free the allocated buffer if acquiring dtl_access_lock fails.
>=20
> Fixes: 4708fba19ade ("powerpc/vpa_dtl: Add interface to expose vpa dtl =
counters via perf")
> Suggested-by: Athira Rajeev <atrajeev@linux.ibm.com>
>=20
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>

Hi Mohammad,

Thanks for the V3, tested this on powerpc

./perf record -vv -a -R -e sched:*,vpa_dtl/dtl_all/ -c 1000000000 sleep =
5

./perf script
            perf   15102 [000] 22143.558807:               =
sched:sched_stat_runtime: comm=3Dperf pid=3D15102 runtime=3D215338 [ns]
            perf   15102 [000] 22143.558816:                     =
sched:sched_waking: comm=3Dmigration/0 pid=3D27 prio=3D0 target_cpu=3D000
            perf   15102 [000] 22143.558818:                     =
sched:sched_wakeup: migration/0:27 [0] CPU:000
            perf   15102 [000] 22143.558819:               =
sched:sched_stat_runtime: comm=3Dperf pid=3D15102 runtime=3D12438 [ns]
            perf   15102 [000] 22143.558820:                     =
sched:sched_switch: perf:15102 [120] R =3D=3D> migration/0:27 [0]
     migration/0      27 [000] 22143.558824:               =
sched:sched_migrate_task: comm=3Dperf pid=3D15102 prio=3D120 orig_cpu=3D0 =
dest_cpu=3D1
     migration/0      27 [000] 22143.558839:               =
sched:sched_stat_runtime: comm=3Dmigration/0 pid=3D27 runtime=3D10876 =
[ns]
     migration/0      27 [000] 22143.558840:                     =
sched:sched_switch: migration/0:27 [0] S =3D=3D> swapper/0:0 [120]
         swapper       0 [000] 22143.558850:                             =
   vpa-dtl: timebase: 5169382455830565 dispatch_reason:priv_doorbell, =
preempt_reason:H_CEDE,
enqueue_to_dispatch_time:467, =
ready_to_enqueue_time:0,waiting_to_ready_time:14840223, processor_id: =
288 c0000000001bafe8 plpar_hcall_norets_notrace+0x18 ([kernel.kallsyms])

Negative scenarios :
- Opened two vpa dtl events on same cpu to make sure alloc doesn=E2=80=99t=
 overwrite the buffer
- Hold lock on /sys/kernel/debug/powerpc/dtl/cpu-0 and attempted =
profiling on cpu 0 via perf=20

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

Thanks
Athira

> ---
> arch/powerpc/perf/vpa-dtl.c | 17 ++++++++++-------
> 1 file changed, 10 insertions(+), 7 deletions(-)
>=20
> diff --git a/arch/powerpc/perf/vpa-dtl.c b/arch/powerpc/perf/vpa-dtl.c
> index 3d34417e6aae..57bc5773949f 100644
> --- a/arch/powerpc/perf/vpa-dtl.c
> +++ b/arch/powerpc/perf/vpa-dtl.c
> @@ -338,7 +338,7 @@ static int vpa_dtl_mem_alloc(int cpu)
> if (!dtl_cache)
> return -ENOMEM;
>=20
> - buf =3D kmem_cache_alloc_node(dtl_cache, GFP_ATOMIC, =
cpu_to_node(cpu));
> + buf =3D kmem_cache_alloc_node(dtl_cache, GFP_KERNEL, =
cpu_to_node(cpu));
> if (!buf) {
> pr_warn("buffer allocation failed for cpu %d\n", cpu);
> return -ENOMEM;
> @@ -350,6 +350,7 @@ static int vpa_dtl_mem_alloc(int cpu)
> static int vpa_dtl_event_init(struct perf_event *event)
> {
> struct hw_perf_event *hwc =3D &event->hw;
> + struct vpa_dtl *dtl =3D &per_cpu(vpa_dtl_cpu, event->cpu);
>=20
> /* test the event attr type for PMU enumeration */
> if (event->attr.type !=3D event->pmu->type)
> @@ -377,6 +378,10 @@ static int vpa_dtl_event_init(struct perf_event =
*event)
> return -EINVAL;
> }
>=20
> + /* Allocate before taking the global spinlock */
> + if (vpa_dtl_mem_alloc(event->cpu))
> + return -ENOMEM;
> +
> spin_lock(&dtl_global_lock);
>=20
> /*
> @@ -391,13 +396,11 @@ static int vpa_dtl_event_init(struct perf_event =
*event)
> */
> if (dtl_global_refc =3D=3D 0 && !down_write_trylock(&dtl_access_lock)) =
{
> spin_unlock(&dtl_global_lock);
> - return -EBUSY;
> - }
> + /* Release the buffer allocated above */
> + kmem_cache_free(dtl_cache, dtl->buf);
> + dtl->buf =3D NULL;
>=20
> - /* Allocate dtl buffer memory */
> - if (vpa_dtl_mem_alloc(event->cpu)) {
> - spin_unlock(&dtl_global_lock);
> - return -ENOMEM;
> + return -EBUSY;
> }
>=20
> /*
> --=20
> 2.43.0
>=20


