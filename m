Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A04606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pFI/hxkX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jplRc3kbNz3c2v;
	Wed, 16 Dec 2026 05:09:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797358140;
	cv=none; b=XKkmypnpR8Te5fZfRoRSpdwMpdy8DWC1xGd8JrTp7msiTqSHfAaLnrnnzInjd2sx7308xa70SdqmfXLJCzu3wVoVQ0EbXt9Eu1A82cmF12qSRZ+iRUmGLhaDv5e8JfgY5tbYGKUmN+J0IDtas5F66y0lnYidvtuHo9Q9tJpK4GEvi4ePjUR+mpb9NOdSn0z17OfDZI4LIfozg8yN9HCEYR+gJhp0wA4/KmH5ZIOGLplAtgTOtx3ViMxBKJn3bHGErowi0mPxI2l4+stj1gGq+OeCq2XFuK+9f5QTpYTARWljquyEl+XkipWo/oB1dHo0f7jNCLRbiQE/MF3JR5N/GA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797358140; c=relaxed/relaxed;
	bh=MkiIZ3P6yJ5XxU9D6EDsTnvi1MycFyosArf8jaPgL0A=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=HutH9EHuCr74w9Oa+O/Mks6s2uExLAzAor/giChl3aChymWqO4vDAnaBgNHFktm0fkZOU+woxN8xLv7NLEzwW+A7X/T9SQXhTjm/pvWDZ4sXzRXvZgjBN4O2k82MZ7fb2sK9vncbMIfgnRUk0v55IwaHZRGCNu4+DwJDykKA8TzKlRmpubFN6XxVdYIvn6TtaKevjUJdjWSlrnfQ/FjS2KItw0yjtXXvYHTRcSwywGbRSrRuBG+1QrgY0jsGWlR/op7U8+Pf6LyXA9XsbHYIWs4ImhscKFRp2ow3niVewq8I3og/q1tlvQM4teHpkba41OaEG9B6327Vg3b5nMQZsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pFI/hxkX; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pFI/hxkX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jplRb2lttz3c2h
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 05:08:59 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0TKn3677581;
	Tue, 15 Dec 2026 18:08:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=MkiIZ3P6yJ5XxU9D6EDsTnvi1MycFyosArf8jaPgL
	0A=; b=pFI/hxkXcYLsfbzk8Z7mf0RDs9XDSUrSWpva4cNq4VI44rp1KcCZ/P1HK
	Fb78RiyivLPpewDRdkErWZ0HHcbsS8QJV65OpyTIpW4kWvbcO76wXWR1f3TRJ2EZ
	g0DourLe2kVqsZIP2yaHCRnTpv2rneFmBUOQKANO/Ju0UBCFTJ6cA5ruVk0RJ0sq
	czO1AmSETGU7KSUaa5em5t9wZ/MEs/4xpeu4egB21NfV3w9220giyX3F7EwB1waV
	GHJpN4dXXhDcNW3Si/gm4DMIjl27T/PGyAEzvpS5CfWiBRrs4HyLeh3hlEjkaCVL
	0h8FMhHrmwxMhiPi7sGbBZNcdJ9TQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemh7q5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:08:39 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH4eCI3889765;
	Tue, 15 Dec 2026 18:08:38 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h2qgf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:08:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFI8bXW41746924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 18:08:37 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7372F5805F;
	Tue, 15 Dec 2026 18:08:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6226B5805C;
	Tue, 15 Dec 2026 18:08:28 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.220.75])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 18:08:28 +0000 (GMT)
From: Athira Rajeev <atrajeev@linux.ibm.com>
To: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, jolsa@kernel.org,
        adrian.hunter@intel.com, james.clark@linaro.org, tmricht@linux.ibm.com,
        maddy@linux.ibm.com, irogers@google.com, namhyung@kernel.org,
        leo.yan@arm.com, kan.liang@linux.intel.com, ravi.bangoria@amd.com,
        mark.rutland@arm.com
Cc: linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org, atrajeev@linux.ibm.com,
        hbathini@linux.vnet.ibm.com, tejas05@linux.ibm.com,
        tshah@linux.ibm.com
Subject: [RFD] powerpc/perf: saving the PowerVM hypervisor hardware trace into perf.data with an AUX area PMU ("hvtrace")
Date: Tue, 15 Dec 2026 23:36:30 +0530
Message-Id: <20261215180630.85159-1-atrajeev@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MSBTYWx0ZWRfXxIhlHdLmG1K1
 dCT0wCPRP6syF8L8zXpu/1ilzvn4mhARtaAgkALcUQxE9tanfWO+f7B+9dcs+Q7RRc8q/3upDAg
 wHmnpf/RPuW2TOoSDhhXBLwP8bOT1xY=
X-Proofpoint-GUID: LnJCQ8xtVQdT8J2_eghi-Q0dqIm0fdQo
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b218228 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8
 a=pVIXnU3BdFjo8-3jfroA:9
X-Proofpoint-ORIG-GUID: AGHI5M7gv9phqlgYSIeW3PkcRiwU1f2y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MSBTYWx0ZWRfXxufN+QQ+KBvn
 wyQBZHOwI8JhkrDd7sgoPwhYNZvYKKq+T+85BPVwp5g5IUGDS8LnyeHA8/21aTeQ7H10TS047mG
 anchHSmzFBZQUtaB99BT9RjellFDugoWDu7Yp4SkDY7CIxha9mYV7biBc29QG9RjFsEWVA6HOPl
 GeWf10/iT3NGDyZlcgyahMfK2x2r4QitAhnULS3upzIAtSyubVH10FvBCjjlcmXtaXmfvvBgt6P
 r679J6dgAYEtxhFwgtNnMXh/M8AMYTMfz0MO2CNSvTNlt7NWAP6tX+FyEgleZqWZNF1nI87i8sM
 6psfUpuphO//LFfnfoMB1dgnoJYCFl1lJpBk1Qqc3+k12AozA9w+5z0Q7oSt2ZFIv79cE47Ukt4
 KDGNlJec6s1/KuMTQKSRKba0E407DllLkYVqOY2wMknajpp9yRJXADavlZuoR8cvkHKiyh6A21z
 AIb5Li2aCZG2pTaLGdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150071
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RFD: saving the PowerVM hypervisor hardware trace into perf.data
     with an AUX area PMU ("hvtrace")
================================================================

Date:  2026-12-15
State: discussion

Sorry for the long mail. I had already posted this work as a series that
went up to V5, and the review of V5 raised valid design concerns
(section 3). I followed up on those points in the V5 thread, but the
discussion did not move forward from there. Looking at it again, I felt
that the context is hard to follow from the V5 thread alone, and that a
V6 on top of it would not make that easier. So instead of posting a V6,
I thought it would be better to summarise the design with an RFD, and to
explain the details in one place: the problem, what review said, the
proposed design, and the feedback I am requesting.

1. Summary
==========

On powerpc, the hypervisor keeps a hardware trace (HTM) per nest target
(node, chip) and per core target (node, chip, core). The only way to read
it is the H_HTM hcall, and only after the trace has been stopped. Today a
user does this by hand through the htmdump debugfs files, one target at a
time, and gets one raw file per target.

This RFD asks whether the following design is acceptable, and for
agreement on its user-visible interface, before the ABI is submitted: a
perf PMU, "hvtrace", that runs the whole sequence (configure, start,
stop, dump, deconfigure) for several targets from one "perf record"
session, and writes the dumped data into the AUX area, so that it ends
up in perf.data.

A session is one event group. perf adds a "session event" as the group
leader; it owns the AUX area. Every other member names one target.

Example usage would be:

  perf record -a \
     -e hvtrace/htm_type=1,nodeindex=0,nodalchipindex=0/ \
     -e hvtrace/htm_type=2,nodeindex=0,nodalchipindex=0,coreindexonchip=3/ \
     -- ./workload
  [ hvtrace: trace stopped, saving it ]
  [ hvtrace: 2 of 2 targets saved, 536870912 bytes ]

Two series will follow after this discussion: the kernel side
(arch/powerpc only) and the perf tools side. The tools series changes
generic perf record code, so that part needs review from the perf
maintainers.

2. Background and the problem
=============================

H_HTM has five operations, used in this order for each target:

  1. CONFIGURE the target.
  2. START tracing.
  3. STOP tracing (after the workload of interest).
  4. DUMP_DATA, repeatedly: each call copies one chunk (offset, physical
     address, size) and returns H_PARTIAL while more remains, H_SUCCESS
     for the last chunk. The hcall does not say how much of the last chunk
     is valid.
  5. DECONFIGURE.

The hypervisor keeps the hardware trace in a private region of 32 MB to
8 GB per target, and the only way to read it is the hcall. The partition
cannot map the trace region, so the data has to be copied out and stored.
The targets are hardware units, not CPUs. The aim is the normal perf
workflow: one "perf record" starts the trace, waits for a workload, stops
the trace and saves every target's data in one perf.data.

What needs to be handled via perf:

  - perf events are scheduled per CPU; the traced units are not CPUs.
  - The data only exists after the trace has stopped, but "perf record"
    ends by disabling its events, and a PMU can write AUX data only while
    its event is enabled. So the data has to be written after the trace
    window is over and while an AUX event is still enabled.
  - Each target has its own hardware buffer; a reader must tell them
    apart in one stream.
  - The hcalls sleep and may be busy for a period of time, and PMU
    callbacks run with interrupts off.

3. Earlier attempt, and what review said
========================================

An earlier series (V5) attempted to manage the hypervisor trace directly
through existing PMU callbacks and perf counter interfaces:

  - It invoked H_HTM hcalls directly inside PMU callbacks (such as
    pmu->start(), pmu->stop() and pmu->read()).
  - It used pmu->read() to stop hardware tracing on its first call and
    used event->count as a flow-control flag to signal completion to
    userspace.
  - It mapped one target per CPU to schedule trace collection.
  - It dumped trace chunks directly from the hardware allocated trace
    buffer to the AUX buffer, without zeroed bounce buffers or stream
    framing.

  time --->

  perf_event_open   pmu->start()           pmu->read() polling loop
  (CONFIGURE)       (START hcall)          - 1st call: issues STOP hcall
                    [Atomic / IRQs off!]   - loops DUMP_DATA hcall into AUX
                                           - sets event->count as done flag
                                           [Sleeping hcalls in atomic ctx!]
      |                  |                              |
      v                  v                              v
  ----+------------------+==============================+------------->
                         |          tracing             |
                                                        ^
                                              pmu->read() drains &
                                              signals via event->count

Review feedback and analysis highlighted architectural issues:

  - Breaking perf semantics: using pmu->read() to copy the trace data to
    the AUX buffer, and event->count for flow control (rather than a real
    counter) and trace draining, is not the standard perf ABI.
  - Misuse of PMU callbacks: PMU callbacks run in atomic context with
    interrupts disabled, whereas H_HTM hcalls can sleep or return busy
    statuses requiring sleep-and-retry delays.
  - CPU scaling limits: tying one target per CPU limits the number of
    traced targets to the system CPU count.

The V5 threads:

  kernel series, cover letter and automated review:
    https://lore.kernel.org/linux-perf-users/20260807143734.1224-1-atrajeev@linux.ibm.com/
  tools series, review by Adrian Hunter:
    https://lore.kernel.org/linux-perf-users/E6D386A3-2F22-44F3-A17D-600CD9379361@linux.ibm.com/

4. The proposed design
======================

To address the review feedback, the proposed design restructures the PMU
and tools around the standard perf AUX architecture:

  1. Groups and AUX area: A synthetic "session event" acts as the group
     leader and owns the AUX buffer, while member events specify the
     hardware trace targets (up to 256 per session).
  2. Asynchronous drain: All H_HTM hcalls are moved out of atomic PMU
     callbacks into a dedicated workqueue item executing in process
     context.
  3. Standard AUX output and completion: AUX buffer writes happen from
     the work item rather than inside pmu->read(), and completion is
     signaled via in-band stream records instead of event->count flags.
  4. Coordinated tools lifecycle: When recording stops, perf disables only
     the target events while keeping the session event active; this
     ensures the AUX-owning event remains enabled while the PMU drains
     and writes trace data into the AUX buffer.
  5. Framed stream format: Dumps are framed into self-describing records
     with sequence numbers, lengths and CRC-32C checksums for integrity.

  perf record (userspace)               hvtrace driver (kernel)
  -----------------------               -----------------------

  1. Setup
     - Open session leader (AUX sink) -> Allocates session & bounce buffer
     - Open target events (1..N)      -> Issues H_HTM(CONFIGURE) per target

  2. Trace Window
     - Enable event group             -> pmu->start() marks session running
                                         Worker issues H_HTM(START)
     - Workload runs...                  (Hypervisor traces hardware)

  3. Stop & Drain
     - Workload ends (or duration_ms)
     - stop_trace() disables targets  -> Worker detects targets stopped:
       (Session leader stays enabled)      Issues H_HTM(STOP) per target
     - Polls AUX ring (drain_status)  -> Worker loops H_HTM(DUMP_DATA):
                                           Frames DATA/END records
                                           Pushes slices to AUX ring
                                           Issues H_HTM(DECONFIGURE)
                                         Worker writes SESSION_END
     - Drains AUX data to perf.data
     - Disables session leader        -> Closes session & frees buffers

4.1 Events

  config:0-7     htm_type         [ 0 session, 1 nest, 2 core ]
  config:8-23    nodeindex
  config:24-39   nodalchipindex
  config:40-55   coreindexonchip  [ core targets only ]
  config1:0-31   duration_ms      [ session event only, 0 = no limit ]
  config1:32     nowrap           [ session event only ]

event_init() rules: every event is opened on the CPU named in the PMU's
cpumask attribute, with no task; frequency mode and inherit are refused;
the caller must be perfmon_capable(). The session event must be a group
leader, a target event a member of that group, opened before the group
is first enabled. One session at a time (-EBUSY), at most 256 targets
(-E2BIG), no target twice (-EEXIST).

CONFIGURE is issued when a target event is opened, so a target that does
not exist or is in use (for instance by htmdump) makes perf_event_open()
fail, with an errno derived from the hcall status (H_STATE/H_BUSY ->
EBUSY, H_PARAMETER/H_Pn -> EINVAL, H_AUTHORITY -> EPERM, H_FUNCTION and
H_NOT_AVAILABLE -> EOPNOTSUPP).

4.2 Trace window and workqueue lifecycle

All sleeping H_HTM operations (START, STOP, DUMP_DATA, DECONFIGURE) run
asynchronously in a per-CPU work item (system_percpu_wq) in process
context. The PMU callbacks only update state flags and trigger the worker:

  - Starting the trace: When the session event is scheduled in,
    pmu->start() marks the session as running and queues the work item
    via irq_work. The work item then issues the START hcall on every
    configured target.
  - Stopping the trace: When perf finishes recording (or when duration_ms
    expires), perf disables the target events. The worker detects that
    target events are disabled (event->state < INACTIVE) and issues the
    STOP hcall for each target.
  - Merely scheduled out: An event being temporarily scheduled out leaves
    event->state as INACTIVE (not disabled), so the worker does not stop
    tracing.
  - Transition to drain: Once all targets are stopped, the worker
    advances the session state to the DRAIN phase.

4.3 Drain

When every target has stopped, a work item bound to the session CPU dumps
the targets one after the other:

  for each target:
      repeat:
          zero the bounce buffer                (1 MB by default)
          dump_data(bounce, size, offset)       may sleep
          build a DATA record header, CRC the payload
          copy header and payload into the AUX area, in transactions
          of at most 256 KB, IRQs off, under a raw spinlock
      until H_SUCCESS or an error
      write the END record; DECONFIGURE the target
  write the SESSION_END record

Why the workqueue copies in short slices under a lock: The work item
writes to the AUX buffer in transactions of at most 256 KB under aux_lock
with IRQs disabled. If the perf core disables the session event,
pmu->stop() runs asynchronously and must ensure that no AUX transaction
remains open before the AUX buffer is freed. pmu->stop() only acquires
aux_lock, clears the running flag, and returns. By having the workqueue
copy in small 256 KB slices, pmu->stop() is held up for at most one
slice, and subsequent copies are stopped immediately. The sleeping
DUMP_DATA hcall executes outside the lock.

Why the work runs on the session CPU: perf_aux_output_end() writes a
PERF_RECORD_AUX to the session event's main ring buffer, which has one
writer CPU.

A ring that is never completely full: perf_aux_output_begin() disables
the event if it finds no room. The driver writes only while more than a
page is free, in units of 128 bytes, and otherwise looks again 1 ms later.

5. The AUX stream format
========================

The AUX area contains a framed stream of records:

  DATA..DATA END(t0)  DATA..DATA END(t1)  ...  END(tN-1)  SESSION_END

  - DATA: Contains a 128-byte header (target index, offset, payload
    length, sequence number, CRC-32C) followed by the raw trace payload.
  - END: Marks completion of a target with its total byte count and
    status.
  - SESSION_END: Final record confirming all targets finished, carrying
    session-wide record and byte totals.

The stream is complete when a valid SESSION_END record is read matching
the preceding totals. A truncated or corrupted stream is detected by
header and payload CRCs. The raw trace data is saved in hardware format;
decoding the hardware trace format itself is left to post-processing
tools.

6. perf tools side
==================

Three optional callbacks in struct auxtrace_record. A PMU without them
sees no change:

  int  (*stop_trace)(itr)     end the trace without disabling the AUX
                              area event; 1 = data still to come
  void (*aux_saved)(itr, cpu, data, len)
                              called with each piece of AUX data after
                              perf has written it to the output
  enum auxtrace_drain (*drain_status)(itr)
                              NONE, PENDING, DONE or FAILED

"perf record", when told to stop, calls stop_trace(). For hvtrace,
stop_trace() disables all target member events while keeping the AUX
session leader event enabled. If data is still to come, perf record
continues reading the ring buffers with a 100 ms poll timeout until
drain_status() reports DONE or FAILED (or the user signals stop again),
and only then disables the session leader event. During that time it
reads the eventfd written by the signal handler so the poll does not
return immediately. With no workload, a DONE before any stop signal
(duration_ms) ends the recording; with a workload, perf stops it with
SIGTERM without reporting SIGTERM as its own exit signal. If the trace
data was not fully saved, perf record exits non-zero.

The hvtrace support planned (tools/perf/arch/powerpc/util/hvtrace.c):

  - system-wide only; no snapshot, sample or --threads mode
  - adds hvtrace/htm_type=0/ unless the user gave one, makes it the group
    leader and first in the list (the AUX area is mapped on the first
    event of a CPU), pins it, sets aux_watermark to a quarter of the area
  - default AUX area 64 MB, at least 4 pages
  - sets freq=0 and sample_period=1 on every hvtrace event (avoids
    per-tick frequency adjustment restarting the session event)
  - stop_trace disables only the target events; aux_saved feeds the
    stream parser; drain_status is DONE at a valid SESSION_END, FAILED
    on a bad stream or after hvtrace.timeout seconds (perf config,
    default 60) without data

Which CPU: the PMU has a cpumask, so with -a the events open on that CPU
only, and with -C on another CPU event_init() returns EINVAL.

7. Design in one picture
========================

  perf record -a \
      -e hvtrace/htm_type=1,nodeindex=0,nodalchipindex=0/ \
      -e hvtrace/htm_type=2,nodeindex=0,nodalchipindex=0,coreindexonchip=3/

  one group, opened on the CPU in
  /sys/bus/event_source/devices/hvtrace/cpumask

  +-------------------------------------------+
  | session event  hvtrace/htm_type=0/        |  leader, pinned,
  |   owns the AUX area                       |  added by perf
  +-------------------------------------------+
  | target event   nest node 0 chip 0         |  member
  | target event   core node 0 chip 0 core 3  |  member
  +-------------------------------------------+

  time --->

  perf_event_open   enable          perf told        SESSION_END    close
  (CONFIGURE)       (START)         to stop          read
      |               |                |                |             |
      v               v                v                v             v
  ----+---------------+================+----------------+-------------+--
                      |   tracing      | DUMP into AUX  |             |
                      |                | DECONFIGURE    |             |
                                       ^                ^
                         perf disables the     perf disables the
                         target events only    session event, closes

  The session event stays enabled after the trace has stopped, so the
  driver can still write the dump into its AUX area. perf disables it once
  the stream says it is complete.

A working implementation of both sides, to look at while reading this, is
in these branches (5 patches each, not yet posted as patches):

  kernel: https://github.com/atrajeev/linux/tree/hvtrace_pmu_kernel
  tools:  https://github.com/atrajeev/linux/tree/hvtrace_pmu_tools

8. Alternatives considered
==========================

  - One event per CPU: a target is a node, chip or core, not a CPU. This
    is what V5 did.
  - Dumping straight into the AUX pages without a bounce buffer: the
    length is unknown until H_SUCCESS, so a header could not precede
    page-aligned payload and framing would be probabilistic.
  - read() or a counter as the completion signal: rejected, completion is
    in the stream.
  - A sysfs status file with sysfs_notify(): new ABI, and no PMU in the
    tree has a live status file.
  - A new PERF_RECORD_AUX flag for "no more data": a uAPI change for one
    PMU, and perf record does not read main-ring records while recording.
  - Reusing PERF_AUX_FLAG_TRUNCATED as the end marker: every tool would
    report lost AUX data.
  - perf disabling all events and then enabling the session event again:
    the data must come while the event is still enabled.
  - Task mode, node or chip masks, a driver-side target list: the units
    are hardware, and the command line should define the session.

9. What I am seeking feedback on
================================

I am seeking feedback on the redesigned architecture before posting the
series for review:

  - Workqueue approach: Is using a dedicated per-CPU work item in process
    context to execute sleeping H_HTM hcalls (START, STOP, DUMP_DATA) and
    stream data into the AUX buffer the right approach for this PMU?
  - PMU group structure: Is the split into a synthetic "session event"
    leader owning the AUX area plus target member events the right model?
  - Selective disable: Is it acceptable that perf disables only the target
    events to stop tracing, while keeping the session leader enabled to
    receive the AUX data from the work item?
  - Generic perf record changes: Are the three auxtrace_record callbacks
    and the perf-added pinned session event acceptable additions to
    generic "perf record"?

Thanks
Athira

