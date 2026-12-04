Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C533D606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 19:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PGWXIUnX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh19m13Jkz2y2f;
	Sat, 05 Dec 2026 06:03:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796411020;
	cv=none; b=Xjjhy4G8vv634d/tNtskKtUiAfyoi1bE7t14mBdbEYziEYBy58udQcMDxKyxvkcVr/RZsfn4PEsyPYh49O0yqpvB9/P4fYOqAHpzTPGP1vV+F8lr/E5tbVYHk05R1FpMX/f4QDlkADjNAjouHZkZaWBRDcEFAl76XXFnc5n9HQqtQvxgdjCvA6bhC5Gdb3Ek3LoJfsc0wP1K83LecGqvD6au6L0nJM1+9NC6WKhOix69h7+3YfKJnj0eKkHc08EydGMYaWNYfK0iTOW69NFJiXghcBWI/cED2225ol7YLgPqfh1GH62ZP+byRyOEBmzggYs+iF337BG/WGU7z+TGpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796411020; c=relaxed/relaxed;
	bh=W9oYBaj0IfbtBOA0VbVnuog5wmWIu6xYtuiEdqPH8SU=;
	h=Content-Type:Message-ID:Date:MIME-Version:Subject:From:To:Cc:
	 References:In-Reply-To; b=FPPqKkUadkcI/JZDczw8WzUtRoVjmyBV4xJOjk/f4HQuEJoCPkgFhZh94QT+75UiLAh24ZX8+WS3H8m3EZfvctuu6d8jHpBK9G7Ti/2SwIVsWNO/guMtlCJFrqZyiQL8BBqVgnPmt/ccMhDYiEaKyCY13u+l67P1Ozgpg1+C64hfN8LZkWOpTzOiJHkvHygmGJEqFbXUCatgfDXtpSyGvn2Aaw0Bgz5ten+XKxtXZ8I0HshgH3/WiFC9aEWwM5QfQXP2SszeF+IS+T5hwLAd5HiVdg6LZR4FFf8QOwAl3RMkfj7fgmkBo1UYRly6XKZhnLVx09BBAApQX0eRwhJtbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PGWXIUnX; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=tshah@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PGWXIUnX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=tshah@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh19j6P8Kz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 06:03:37 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6wwa2826323;
	Fri, 4 Dec 2026 19:03:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=W9oYBaj0IfbtBOA0VbVnuog5wmWIu6
	xYtuiEdqPH8SU=; b=PGWXIUnXOzRx+yvGOT2N683cs7ggaT7h7goLlW6PgqmngU
	8tc/LNgcYJ4YNKQFVeqyx6iB4J9Dbh6ktORNdZbbOw/m691OJUqsYz4QpV2/k1td
	rpBSNetgakpZsjpBBH4qQk0XjgnanYB7cfxkMo2TWgOuYW4kHQf7uvkCKdaNkyvN
	wbTzjkfv1NIFfkCjDREG48cznPu5HLbuhEQ3oeHjHFssoc7O2Cu0nSC96Kg7N/ek
	85+PRm3xzO35a48Riv2fR3ixSPiWgi6jgWQPdKCEUf95z7kU11yaDL1KT234itlR
	Vao0jDId08dUrUyB9V8WQakJmdGbKXVXZIaI/R8A==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg3cmw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 19:03:27 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I8bVJ2525438;
	Fri, 4 Dec 2026 19:03:27 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9ecp7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 19:03:27 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4J3OYR64094586
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 19:03:24 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67B725804E;
	Fri,  4 Dec 2026 19:03:24 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6D53D5803F;
	Fri,  4 Dec 2026 19:03:16 +0000 (GMT)
Received: from [9.39.25.59] (unknown [9.39.25.59])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 19:03:16 +0000 (GMT)
Content-Type: multipart/alternative;
 boundary="------------6H2F89FnhiG8dtnsl31iO1a0"
Message-ID: <6848b37b-40db-447c-bd34-63519e2a3363@linux.ibm.com>
Date: Sat, 5 Dec 2026 00:33:14 +0530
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
Subject: Re: [RFC PATCH v4 0/5] Add perf.data tracepoint events to trace.dat
 conversion
From: Tanushree Shah <tshah@linux.ibm.com>
To: Tejas <tejas05@linux.ibm.com>, acme@kernel.org, jolsa@kernel.org,
        adrian.hunter@intel.com, vmolnaro@redhat.com, mpetlan@redhat.com,
        tmricht@linux.ibm.com, maddy@linux.ibm.com, irogers@google.com,
        namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        atrajeev@linux.ibm.com, hbathini@linux.ibm.com, Tejas.Manhas1@ibm.com,
        Tanushree.Shah@ibm.com, rostedt@goodmis.org
References: <20260822062729.882005-1-tshah@linux.ibm.com>
 <bb2d77d7-fb98-451c-b3fd-5a4d9b865282@linux.ibm.com>
 <68fd369c-ccf5-4992-8ff0-1acf1470aa0c@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <68fd369c-ccf5-4992-8ff0-1acf1470aa0c@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 6JWLoXC7uonGiHakng5Rc_gsprwqLOJg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NCBTYWx0ZWRfX7koS3+C5J31Q
 35QqZW6jEz3gsRqUEtHtMxsVYX7qBp2+EvIYSwaVFSdzLLRxAMlxTaPcIsTnSTuWof/erR3k9Pp
 8VDVRfcD7EsGyD1bEu6r9h+OmDk2raM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NCBTYWx0ZWRfXwQRMUHB9yVjW
 s9/dBtyzs6P5HPrWdv+CRbXmQFiNDMZeASZVoUKlTMp8W4URh2CzmfD3Sw10mm3DHKbxotsJOSN
 LHxZ6h6TsdgBvodeFSnzxJYhjKmpksRskA+OV07qm4Gh7m8YBWTxJAQ1oNT7pWqJpgR7JzsPTSY
 gxvWBdGOGyvvO0IpqB992tl9KXJxjs/CSbiLXRoqfaHqjJwE0gY3p7XPOofD7FBBFh16Kvr5Yn8
 gCU/sJR7mNNHEweG8cMt/Iue837ciUkpFKscwV3/tttKPVvhxaWbnwA8E9iAIneNYQJBsf9eXAW
 HCCNfJnXuJvo9XAzZIB0n1C4wGr1OF+R+T5+ftXnAxuGoRk1AfX+WiuUyriGnT1cxkVarcr5aaj
 +oBNZnp8pv/XC3jvYxl1D7m+bA80sUob0VLl3J4JX/wpE4vEkKP3AdxgWbYQAIvEyi4ls1EPNhS
 69zBM6J5JnYKMpQjcnQ==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b130e80 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=r77TgQKjGQsHNAKrUKIA:9 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=bLQ2iBa_yKLIrJ7DaNMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-dWpS-1ygDFLJVfOyYkA:9 a=lAulQZ4b7bRuU9Rk:21 a=_W_S_7VecoQA:10
 a=lqcHg5cX4UMA:10
X-Proofpoint-GUID: GyapiTA8PxTVuR2tbvHNPnXNmplAZliN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040074
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------6H2F89FnhiG8dtnsl31iO1a0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Tejas, Thanks again for testing this. Below are some 
clarifications on your observations

On 11/30/26 6:29 PM, Tanushree Shah wrote:
>
> Hello Tejas,
>
> Thanks for testing this. Let me go through the observations once and 
> will get back to you.
>
> On 11/28/26 2:23 PM, Tejas wrote:
>> On 22/08/26 11:57 am, Tanushree Shah wrote:
>>> This RFC patch series introduces support for converting perf.data files
>>> containing tracepoint events into trace.dat format, enabling seamless
>>> visualization and analysis using KernelShark.
>>>
>>> ======================
>>> Background and Motivation
>>> ======================
>>>
>>> Currently, perf and trace-cmd operate as separate tracing ecosystems with
>>> incompatible data formats. Users who collect tracepoint data with
>>> 'perf record' cannot easily visualize it in KernelShark's graphical
>>> timeline view or leverage trace-cmd's analysis capabilities.
>>>
>>> This creates workflow friction when users need to:
>>>
>>> - Visualize perf tracepoint data in KernelShark's interactive graphical
>>>    timeline
>>> - Share trace data between perf and trace-cmd workflows and toolchains
>>> - Perform architecture-independent conversion and analysis of traces
>>>
>>> This conversion bridge eliminates these barriers by enabling seamless
>>> data exchange between perf and trace-cmd ecosystems, allowing users to
>>> choose the best tool for each analysis phase.
>>>
>>> ======================
>>> Implementation Overview
>>> ======================
>>>
>>> The series implements the trace.dat file format specification (version 7)
>>> within perf's data conversion framework.
>>>
>>> **Patch 1/5: Core trace.dat Export Infrastructure**
>>> Introduces util/trace-dat.c and util/trace-dat.h implementing:
>>> - Per-CPU raw event buffer management (init, collect, free)
>>> - Ftrace ring buffer page construction
>>> - trace.dat section writers (strings, options, flyrecord sections)
>>>
>>> **Patch 2/5: Metadata Integration**
>>> Extends util/trace-event-read.c to write trace.dat metadata during
>>> perf.data
>>> parsing:
>>> - Initial format header (magic, version, endian, page size, compression)
>>> - Section 16: HEADER INFO (header_page + header_event)
>>> - Section 17: FTRACE EVENT FORMATS
>>> - Section 18: EVENT FORMATS (per system/event format files)
>>> - Section 19: KALLSYMS
>>> - Section 21: CMDLINES
>>> - Section 15: STRINGS (written last after all sections)
>>>
>>> **Patch 3/5: Conversion Backend**
>>> Implements util/data-convert-trace.c with trace_convert__perf2dat()
>>> function:
>>> - Processes PERF_TYPE_TRACEPOINT samples via process_sample_event()
>>> - Collects raw event data per-CPU using trace_dat__collect_cpu_event()
>>> - Writes OPTIONS sections (CPUCOUNT, TRACECLOCK, metadata offsets)
>>> - Writes FLYRECORD section with per-CPU ring buffer pages
>>>
>>> **Patch 4/5: User Interface**
>>> Extends tools/perf/builtin-data.c with --to-trace-dat option:
>>> - Adds command-line option for trace.dat output
>>> - Mutually exclusive with --to-ctf and --to-json
>>> - Calls trace_convert__perf2dat() to perform conversion
>>>
>>> **Patch 5/5: Shell Test**
>>> Adds a shell test (tools/perf/tests/shell/) covering normal tracepoint
>>> recordings, pipe mode and mixed tracepoint/non-tracepoint recording
>>> conversions and --force flag behaviour.
>>>
>>> ======================
>>> Current Implementation Details
>>> ======================
>>>
>>> **trace.dat Format Version:**
>>> The implementation currently targets trace.dat format version 7, which
>>> is the stable version supported by current trace-cmd releases (v3.x).
>>> This version is hardcoded to ensure compatibility with existing
>>> trace-cmd and KernelShark installations. Future enhancements could add
>>> version negotiation or support for newer format versions as they become
>>> standardized.
>>>
>>> **Compression Strategy:**
>>> Compression is explicitly disabled (set to NONE) in the generated
>>> trace.dat files.
>>> This design choice:
>>> - Simplifies the initial implementation and testing
>>> - Ensures maximum compatibility across trace-cmd versions
>>> - Avoids external compression library dependencies
>>>
>>> Future work could add support for various compression algorithms (zlib,
>>> zstd, lz4) with runtime selection via command-line options, significantly
>>> reducing file sizes for large traces.
>>>
>>> ======================
>>> Usage Example
>>> ======================
>>>
>>> ```bash
>>> *Record tracepoint events with perf*
>>> perf record -e sched:sched_switch -e sched:sched_wakeup -a sleep 10
>>>
>>> *Convert to trace.dat format*
>>> perf data convert --to-trace-dat=output.dat
>>>
>>> *Verify trace.dat structure*
>>> trace-cmd dump --summary output.dat
>>>
>>> *Analyze with trace-cmd*
>>> trace-cmd report output.dat
>>>
>>> *Visualize in KernelShark*
>>> kernelshark output.dat
>>> ```
>>>
>>> **Conversion Output:**
>>> ```
>>> [ perf data convert: Converted 'perf.data' into trace.dat format
>>> 'output.dat' ]
>>> [ perf data convert: Converted 2684 events ]
>>> ```
>>> **trace-cmd dump --summary Output:**
>>> ```
>>>   Tracing meta data in file output.dat:
>>> 	[Initial format]
>>> 		7	[Version]
>>> 		0	[Little endian]
>>> 		8	[Bytes in a long]
>>> 		65536	[Page size, bytes]
>>> 		none	[Compression algorithm]
>>> 			[Compression version]
>>> 	[buffer "", "local" clock, 65536 page size, 16 cpus, 1048576 bytes
>>>      flyrecord data]
>>> 	[10 options]
>>> 	[Saved command lines, 0 bytes]
>>> 	[Kallsyms, 0 bytes]
>>> 	[Ftrace format, 0 events]
>>> 	[Header page, 206 bytes]
>>> 	[Header event, 205 bytes]
>>> 	[Events format, 1 systems]
>>> 	[9 sections]
>>> ```	
>>> ======================
>>> Testing and Verification
>>> ======================
>>>
>>> The series has been extensively tested with:
>>> - Various tracepoint events (sched, irq, syscalls, block I/O)
>>> - Mixed recordings containing both tracepoint and non-tracepoint events
>>>    (only tracepoints converted)
>>> - Verification with trace-cmd report and KernelShark visualization
>>> - Memory leak testing with Valgrind (0 bytes leaked)
>>> - Cross-architecture testing: v1 tested x86_64 and ppc64le. v2 adds
>>>    s390 (big-endian) perf.data converted on both ppc64le
>>>    (little-endian) and x86_64 (little-endian) hosts, in addition to
>>>    same-arch x86_64 (LE->LE) and ppc64le (BE->BE) conversion.
>>> - Pipe mode support has been tested end-to-end. (in v2)
>>> - Time filtering: verified --time option correctly limits converted
>>>    events to the requested range, consistent with --to-json behaviour.
>>>    (in v4)
>>>
>>> All generated trace.dat files successfully open in:
>>> - trace-cmd report (v3.1+)
>>> - KernelShark (v2.0+)
>>>
>>>
>>> ======================
>>> Next Steps
>>> ======================
>>>
>>> We would highly appreciate reviews, comments, and feedback on:
>>> - The overall architectural approach and integration points
>>> - Compatibility considerations with trace-cmd ecosystem
>>> - Performance characteristics for large-scale traces
>>> - Additional use cases or workflow scenarios
>>> - Future enhancement priorities
>>>
>>> ---
>>> Changes in v4
>>>
>>> Addressing Sashiko AI review findings on v3:
>>>
>>> Timestamp correctness (trace-dat.c):
>>>    - Fix TIME_EXTEND delta_upper shift: >> 5 (TRACE_DAT_RECORD_TIME_SHIFT)
>>>      should be >> 27, causing wildly inflated timestamps in trace-cmd.
>>>    - Advance base_ts after every event so time_delta is relative to the
>>>      preceding record, not a stale page base.
>>>    - Introduce page_base_ts updated only at page boundaries, keeping the
>>>      page header timestamp correct independently of per-event base_ts.
>>>
>>> Memory safety (trace-dat.c):
>>>    - Fix leak on TIME_EXTEND calloc() failure: use goto out_free instead
>>>      of return -ENOMEM so page_records/page_rec_sizes are freed.
>>>
>>> I/O correctness (trace-event-read.c):
>>>    - Check fseek() return values when patching the event formats section
>>>      size; set trace_dat_write_failed on any failure to prevent silent
>>>      corruption of subsequent writes.
>>>
>>> Resource management (data-convert-trace.c):
>>>    - Fix orphaned 0-byte output file when fdopen() fails in !opts->force
>>>      path: use goto out_close so unlink() is called on error.
>>>    - Honor --time filtering using perf_time__parse_for_ranges() and
>>>      perf_time__ranges_skip_sample(), consistent with JSON/CTF converters.
>>>    - Add explicit <stdio.h> include for fdopen()/fopen()/fclose().
>>>
>>> Header (trace-dat.h):
>>>    - Add explicit <stdint.h> for uint16_t/uint32_t/uint64_t on musl libc.
>>>
>>> Shell test (patch 5):
>>>    - Replace 'cycles' with 'cpu-clock -a' for portability on s390, KVM
>>>      guests and unprivileged containers without hardware PMU support.
>>>    - Add -a to all perf record/sleep invocations per Ian's suggestion.
>>>    - Fix EXIT trap to pass through exit code 2 (skip) unchanged.
>>>    - Move second mktemp after trap registration to avoid temp file leak.
>>>    - Drop rm -f "$result" before converter in test_trace_converter_command;
>>>      --force handles overwriting and deleting first opens a symlink race.
>>>    - Move rm -f "$result" to before perf record in pipe and mixed-events
>>>      tests to prevent stale output being validated on early return.
>>>
>>> Changes in v3
>>>
>>> - Rebase on latest perf-tools-next and resolve merge conflicts.
>>> - Drop evsel parameter from process_sample_event() following upstream
>>>    commit "perf tool: Remove evsel from tool APIs that pass the sample".
>>>
>>> Changes in v2
>>>
>>> Addressing the Sashiko AI review findings on v1:
>>>   
>>> Cross-arch correctness:
>>>    - Introduce to_file_u16/u32/u64 helpers (wrapping tep_read_number())
>>>      to write all multi-byte fields in the recorded machine's byte order;
>>>      apply throughout metadata sections and flyrecord page/record headers
>>>      (ts, commit, TIME_EXTEND, large-event data_len).
>>>    - Fix flyrecord record header bit layout for big-endian files.
>>>      The record header word bit layout differs by file endianness,
>>>      matching kbuffer-parse.c type_len4host()/ts4host():
>>>        LE: type_len in bits [4:0],   time_delta in bits [31:5]
>>>        BE: type_len in bits [31:27], time_delta in bits [26:0]
>>>   
>>> Pipe mode:
>>>    - Add process_attr(), process_feature(), and process_tracing_data()
>>>      callbacks required for pipe mode operation.
>>>    - Defer CPU buffer initialisation until the first tracepoint sample,
>>>      after process_feature()/process_tracing_data() have populated the
>>>      session header. This ensures the recorded machine's CPU count is
>>>      used rather than the host's - critical for cross-platform analysis.
>>>   
>>> Format compliance:
>>>    - Implement TIME_EXTEND records for timestamp deltas >27 bits to
>>>      prevent silent truncation and maintain chronological ordering.
>>>    - Fix large event encoding (>=29 words): use type_len=0 with a
>>>      separate 32-bit length word, avoiding collision with reserved types
>>>      (PADDING=29, TIME_EXTEND=30, TIME_STAMP=31).
>>>    - Add bounds check rejecting records larger than a page payload before
>>>      batching, preventing heap overflow in trace_dat__write_page().
>>>    - Fix flyrecord section_size to exclude the 16-byte section header,
>>>      matching trace.dat specification and trace-cmd behaviour.
>>>   
>>> CLI behavior:
>>>    - Fix --force flag: open with O_CREAT|O_EXCL when force is not set,
>>>      failing with -EEXIST instead of silently overwriting existing files.
>>>   
>>> Memory safety:
>>>    - Fix realloc overwrite of cpu_events->events and page_records on
>>>      failure: use temporary pointers, only commit on success.
>>>    - Fix use-after-free/double-free in sequential page_records realloc
>>>      failure: replace with malloc+memcpy+free pattern.
>>>    - Fix section_size computed from before section header position.
>>>    - Add NULL checks for get_tracing_file(), calloc() padding, and
>>>      trace_dat_options_offset assignment on write failure.
>>>    - Use goto out_free on record allocation failure to avoid leaking
>>>      accumulated page_records entries.
>>>    - Replace direct read() with do_read() in read_proc_kallsyms() to
>>>      handle short reads correctly.
>>>    - On fwrite failure, set trace_dat_write_failed and continue parsing
>>>      so that perf.data processing completes normally.
>>>   
>>> Testing (new in v2):
>>>    - Add shell test covering conversion, trace-cmd dump validation,
>>>      sched_switch event verification, and --force flag behaviour.
>>>   
>>> Documentation (new in v2):
>>>    - Add documentation for 'perf data convert --to-trace-dat', covering
>>>      usage and supported options.
>>>
>>> v1:https://lore.kernel.org/linux-perf-users/20260608125951.90425-2-tshah@linux.ibm.com/
>>>
>>> Tanushree Shah (5):
>>>    perf/trace-dat: Add trace.dat export infrastructure
>>>    perf/trace-event: Write trace.dat metadata sections during parsing
>>>    perf data-convert: Add perf.data to trace.dat conversion backend
>>>    perf data: Add --to-trace-dat option for converting perf.data
>>>      tracepoint events into trace.dat format
>>>    perf test: Add test validating trace.dat generated by 'perf data
>>>      convert --to-trace-dat'
>>>
>>>   tools/perf/Documentation/perf-data.txt        |   7 +
>>>   tools/perf/builtin-data.c                     |  43 +
>>>   ...rf_data_converter_tracepoints_trace_dat.sh | 173 ++++
>>>   tools/perf/util/Build                         |   2 +
>>>   tools/perf/util/data-convert-trace.c          | 264 ++++++
>>>   tools/perf/util/data-convert.h                |   4 +
>>>   tools/perf/util/trace-dat.c                   | 883 ++++++++++++++++++
>>>   tools/perf/util/trace-dat.h                   | 114 +++
>>>   tools/perf/util/trace-event-read.c            | 307 +++++-
>>>   9 files changed, 1790 insertions(+), 7 deletions(-)
>>>   create mode 100755 tools/perf/tests/shell/test_perf_data_converter_tracepoints_trace_dat.sh
>>>   create mode 100644 tools/perf/util/data-convert-trace.c
>>>   create mode 100644 tools/perf/util/trace-dat.c
>>>   create mode 100644 tools/perf/util/trace-dat.h
>> Hi Tanushree,
>>
>> I tested this series on a ppc64le LPAR.
>> Setup:
>>    - 16 CPUs, 64K page size
>>    - Base: torvalds/linux master at 9437ee8b6cf6.
>>    - perf built with libtraceevent, trace-cmd 3.3.1
>> Applying the series:
>>    Patches 1 and 2 applied cleanly. Patch 3 failed on a context mismatch
>>    in tools/perf/util/Build, because the lines after data-convert-json.o
>>    have moved on master. I added the one line by hand:
>>      perf-util-$(CONFIG_LIBTRACEEVENT) += data-convert-trace.o
>>    Patches 4 and 5 then applied cleanly. The series is probably based on
>>    perf-tools-next, so this may only be a base difference.
>> Results:
>>    - perf test -v trace-dat ("perf data convert --to-trace-dat" command
>>      test) passes.
>>    - perf record -e sched:sched_switch -a -- sleep 3 gave 496 events.
>>      The converted file is read by trace-cmd report with no warnings.
>>      Event count, per-CPU timestamps and sched_switch payload text match
>>      perf script, and trace-cmd dump shows 16 CPUs and a 64K page size.
>>    - A larger run with sched:sched_switch, sched_wakeup and
>>      sched_process_exit under perf bench sched messaging produced 171873
>>      events (23 MB). All 171873 events converted. The flyrecord section
>>      is about 11.9 MB (about 180 pages over 16 CPUs), so the multi-page
>>      path was exercised. Event count, payload text, CPU numbers and
>>      timestamps match perf script, and timestamps never go backwards on
>>      any CPU.
>> Observations:
>>    - trace-cmd prints timestamps rounded to the nearest microsecond,
>>      while the default perf script output truncates. The two differ by
>>      1 us on about half the events. The converted timestamps match
>>      perf script --ns after rounding to the nearest microsecond, so I
>>      don't think this is an issue with the conversion.
Thanks for checking this. The file stores the timestamps in
nanoseconds: trace-cmd report -t prints the same values as
perf script --ns. As you noted, the two tools simply print them to
microsecond precision differently, so no change is needed in the
conversion.
>>    - The saved cmdlines, kallsyms and ftrace format sections in the
>>      output are empty. The task name of the first event can show as
>>      "<...>" in trace-cmd report. Is this expected for this version of
>>      the series?
Saved cmdlines: at record time, perf copies the kernel's
saved_cmdlines table from tracefs into the tracing data of
perf.data, as it is at that moment. The kernel only fills this
table while tracefs event recording is enabled, so a plain
perf record -e <tracepoint> usually leaves it empty. In that case,
task names show as "<...>" in trace-cmd and KernelShark. For sched
events, the libtraceevent sched_switch plugin registers the comm
from the event payload, so only the first event of each task is
affected. Other tracepoints are affected throughout. If the table
is non-empty, it holds only the tasks the kernel saw while tracefs
recording was on, so the task running at that moment (such as the
perf process itself) is not in it and also shows as "<...>".

A possible follow-up is to build the table from the COMM/FORK
records in perf.data when it is empty.


Kallsyms: this is expected. Since commit 6e5259e9b5b7 ("perf tools:
Stop copying kallsyms into the perf.data file header"), perf record
no longer saves /proc/kallsyms in perf.data and writes an empty
section instead. perf script resolves %ps/%pS addresses at report
time, using the symbol tables available on the host (typically
/proc/kallsyms), so it prints function names. The converter has no
kallsyms text to copy, so trace-cmd and KernelShark show the raw
addresses for such fields, for example: for timer:hrtimer_start

Ftrace formats: at record time, perf copies the format files of the
recorded events from tracefs (events/ftrace/<event>/format) into
the tracing data of perf.data. Only the ftrace-system events that
were requested with -e are copied. For sched:, irq: and syscalls:
recordings no ftrace event is requested, so nothing is copied, the
section is empty, and no ftrace events appear in the output. With
-e ftrace:function the section is populated.
>> I have not tested HTM, CPU hotplug or SMT-off recordings, or error
>> paths such as a full disk. I will follow up if I run those.
>>
>> Tested-by: Tejas Manhas<tejas05@linux.ibm.com>
>>
>> Thanks,
>> Tejas Manhas
Thanks
Tanushree Shah
--------------6H2F89FnhiG8dtnsl31iO1a0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><font face="monospace">Hello Tejas, Thanks again for testing
        this. Below are some clarifications on your observations</font><br>
      <br>
    </p>
    <div class="moz-cite-prefix">On 11/30/26 6:29 PM, Tanushree Shah
      wrote:<br>
    </div>
    <blockquote type="cite"
      cite="mid:68fd369c-ccf5-4992-8ff0-1acf1470aa0c@linux.ibm.com">
      <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
      <p>Hello Tejas, <br>
        <br>
        Thanks for testing this. Let me go through the observations once
        and will get back to you. </p>
      <div class="moz-cite-prefix">On 11/28/26 2:23 PM, Tejas wrote:<br>
      </div>
      <blockquote type="cite"
        cite="mid:bb2d77d7-fb98-451c-b3fd-5a4d9b865282@linux.ibm.com">
        <meta http-equiv="Content-Type"
          content="text/html; charset=UTF-8">
        <pre class="moz-cite-prefix">On 22/08/26 11:57 am, Tanushree Shah wrote:
</pre>
        <blockquote type="cite"
          cite="mid:20260822062729.882005-1-tshah@linux.ibm.com">
          <pre wrap="" class="moz-quote-pre">This RFC patch series introduces support for converting perf.data files
containing tracepoint events into trace.dat format, enabling seamless
visualization and analysis using KernelShark.

======================
Background and Motivation
======================

Currently, perf and trace-cmd operate as separate tracing ecosystems with
incompatible data formats. Users who collect tracepoint data with
'perf record' cannot easily visualize it in KernelShark's graphical
timeline view or leverage trace-cmd's analysis capabilities.

This creates workflow friction when users need to:

- Visualize perf tracepoint data in KernelShark's interactive graphical
  timeline
- Share trace data between perf and trace-cmd workflows and toolchains
- Perform architecture-independent conversion and analysis of traces

This conversion bridge eliminates these barriers by enabling seamless
data exchange between perf and trace-cmd ecosystems, allowing users to
choose the best tool for each analysis phase.

======================
Implementation Overview
======================

The series implements the trace.dat file format specification (version 7)
within perf's data conversion framework.

**Patch 1/5: Core trace.dat Export Infrastructure**
Introduces util/trace-dat.c and util/trace-dat.h implementing:
- Per-CPU raw event buffer management (init, collect, free)
- Ftrace ring buffer page construction
- trace.dat section writers (strings, options, flyrecord sections)

**Patch 2/5: Metadata Integration**
Extends util/trace-event-read.c to write trace.dat metadata during
perf.data
parsing:
- Initial format header (magic, version, endian, page size, compression)
- Section 16: HEADER INFO (header_page + header_event)
- Section 17: FTRACE EVENT FORMATS
- Section 18: EVENT FORMATS (per system/event format files)
- Section 19: KALLSYMS
- Section 21: CMDLINES
- Section 15: STRINGS (written last after all sections)

**Patch 3/5: Conversion Backend**
Implements util/data-convert-trace.c with trace_convert__perf2dat()
function:
- Processes PERF_TYPE_TRACEPOINT samples via process_sample_event()
- Collects raw event data per-CPU using trace_dat__collect_cpu_event()
- Writes OPTIONS sections (CPUCOUNT, TRACECLOCK, metadata offsets)
- Writes FLYRECORD section with per-CPU ring buffer pages

**Patch 4/5: User Interface**
Extends tools/perf/builtin-data.c with --to-trace-dat option:
- Adds command-line option for trace.dat output
- Mutually exclusive with --to-ctf and --to-json
- Calls trace_convert__perf2dat() to perform conversion

**Patch 5/5: Shell Test**
Adds a shell test (tools/perf/tests/shell/) covering normal tracepoint
recordings, pipe mode and mixed tracepoint/non-tracepoint recording
conversions and --force flag behaviour.

======================
Current Implementation Details
======================

**trace.dat Format Version:**
The implementation currently targets trace.dat format version 7, which
is the stable version supported by current trace-cmd releases (v3.x).
This version is hardcoded to ensure compatibility with existing
trace-cmd and KernelShark installations. Future enhancements could add
version negotiation or support for newer format versions as they become
standardized.

**Compression Strategy:**
Compression is explicitly disabled (set to NONE) in the generated
trace.dat files.
This design choice:
- Simplifies the initial implementation and testing
- Ensures maximum compatibility across trace-cmd versions
- Avoids external compression library dependencies

Future work could add support for various compression algorithms (zlib,
zstd, lz4) with runtime selection via command-line options, significantly
reducing file sizes for large traces.

======================
Usage Example
======================

```bash
*Record tracepoint events with perf*
perf record -e sched:sched_switch -e sched:sched_wakeup -a sleep 10

*Convert to trace.dat format*
perf data convert --to-trace-dat=output.dat

*Verify trace.dat structure*
trace-cmd dump --summary output.dat

*Analyze with trace-cmd*
trace-cmd report output.dat

*Visualize in KernelShark*
kernelshark output.dat
```

**Conversion Output:**
```
[ perf data convert: Converted 'perf.data' into trace.dat format
'output.dat' ]
[ perf data convert: Converted 2684 events ]
```
**trace-cmd dump --summary Output:**
```
 Tracing meta data in file output.dat:
	[Initial format]
		7	[Version]
		0	[Little endian]
		8	[Bytes in a long]
		65536	[Page size, bytes]
		none	[Compression algorithm]
			[Compression version]
	[buffer "", "local" clock, 65536 page size, 16 cpus, 1048576 bytes
    flyrecord data]
	[10 options]
	[Saved command lines, 0 bytes]
	[Kallsyms, 0 bytes]
	[Ftrace format, 0 events]
	[Header page, 206 bytes]
	[Header event, 205 bytes]
	[Events format, 1 systems]
	[9 sections]
```	
======================
Testing and Verification
======================

The series has been extensively tested with:
- Various tracepoint events (sched, irq, syscalls, block I/O)
- Mixed recordings containing both tracepoint and non-tracepoint events
  (only tracepoints converted)
- Verification with trace-cmd report and KernelShark visualization
- Memory leak testing with Valgrind (0 bytes leaked)
- Cross-architecture testing: v1 tested x86_64 and ppc64le. v2 adds
  s390 (big-endian) perf.data converted on both ppc64le
  (little-endian) and x86_64 (little-endian) hosts, in addition to
  same-arch x86_64 (LE-&gt;LE) and ppc64le (BE-&gt;BE) conversion.
- Pipe mode support has been tested end-to-end. (in v2)
- Time filtering: verified --time option correctly limits converted
  events to the requested range, consistent with --to-json behaviour.
  (in v4)

All generated trace.dat files successfully open in:
- trace-cmd report (v3.1+)
- KernelShark (v2.0+)


======================
Next Steps
======================

We would highly appreciate reviews, comments, and feedback on:
- The overall architectural approach and integration points
- Compatibility considerations with trace-cmd ecosystem
- Performance characteristics for large-scale traces
- Additional use cases or workflow scenarios
- Future enhancement priorities

---
Changes in v4

Addressing Sashiko AI review findings on v3:

Timestamp correctness (trace-dat.c):
  - Fix TIME_EXTEND delta_upper shift: &gt;&gt; 5 (TRACE_DAT_RECORD_TIME_SHIFT)
    should be &gt;&gt; 27, causing wildly inflated timestamps in trace-cmd.
  - Advance base_ts after every event so time_delta is relative to the
    preceding record, not a stale page base.
  - Introduce page_base_ts updated only at page boundaries, keeping the
    page header timestamp correct independently of per-event base_ts.

Memory safety (trace-dat.c):
  - Fix leak on TIME_EXTEND calloc() failure: use goto out_free instead
    of return -ENOMEM so page_records/page_rec_sizes are freed.

I/O correctness (trace-event-read.c):
  - Check fseek() return values when patching the event formats section
    size; set trace_dat_write_failed on any failure to prevent silent
    corruption of subsequent writes.

Resource management (data-convert-trace.c):
  - Fix orphaned 0-byte output file when fdopen() fails in !opts-&gt;force
    path: use goto out_close so unlink() is called on error.
  - Honor --time filtering using perf_time__parse_for_ranges() and
    perf_time__ranges_skip_sample(), consistent with JSON/CTF converters.
  - Add explicit &lt;stdio.h&gt; include for fdopen()/fopen()/fclose().

Header (trace-dat.h):
  - Add explicit &lt;stdint.h&gt; for uint16_t/uint32_t/uint64_t on musl libc.

Shell test (patch 5):
  - Replace 'cycles' with 'cpu-clock -a' for portability on s390, KVM
    guests and unprivileged containers without hardware PMU support.
  - Add -a to all perf record/sleep invocations per Ian's suggestion.
  - Fix EXIT trap to pass through exit code 2 (skip) unchanged.
  - Move second mktemp after trap registration to avoid temp file leak.
  - Drop rm -f "$result" before converter in test_trace_converter_command;
    --force handles overwriting and deleting first opens a symlink race.
  - Move rm -f "$result" to before perf record in pipe and mixed-events
    tests to prevent stale output being validated on early return.

Changes in v3

- Rebase on latest perf-tools-next and resolve merge conflicts.
- Drop evsel parameter from process_sample_event() following upstream
  commit "perf tool: Remove evsel from tool APIs that pass the sample".

Changes in v2

Addressing the Sashiko AI review findings on v1:
 
Cross-arch correctness:
  - Introduce to_file_u16/u32/u64 helpers (wrapping tep_read_number())
    to write all multi-byte fields in the recorded machine's byte order;
    apply throughout metadata sections and flyrecord page/record headers
    (ts, commit, TIME_EXTEND, large-event data_len).
  - Fix flyrecord record header bit layout for big-endian files.
    The record header word bit layout differs by file endianness,
    matching kbuffer-parse.c type_len4host()/ts4host():
      LE: type_len in bits [4:0],   time_delta in bits [31:5]
      BE: type_len in bits [31:27], time_delta in bits [26:0]
 
Pipe mode:
  - Add process_attr(), process_feature(), and process_tracing_data()
    callbacks required for pipe mode operation.
  - Defer CPU buffer initialisation until the first tracepoint sample,
    after process_feature()/process_tracing_data() have populated the
    session header. This ensures the recorded machine's CPU count is
    used rather than the host's - critical for cross-platform analysis.
 
Format compliance:
  - Implement TIME_EXTEND records for timestamp deltas &gt;27 bits to
    prevent silent truncation and maintain chronological ordering.
  - Fix large event encoding (&gt;=29 words): use type_len=0 with a
    separate 32-bit length word, avoiding collision with reserved types
    (PADDING=29, TIME_EXTEND=30, TIME_STAMP=31).
  - Add bounds check rejecting records larger than a page payload before
    batching, preventing heap overflow in trace_dat__write_page().
  - Fix flyrecord section_size to exclude the 16-byte section header,
    matching trace.dat specification and trace-cmd behaviour.
 
CLI behavior:
  - Fix --force flag: open with O_CREAT|O_EXCL when force is not set,
    failing with -EEXIST instead of silently overwriting existing files.
 
Memory safety:
  - Fix realloc overwrite of cpu_events-&gt;events and page_records on
    failure: use temporary pointers, only commit on success.
  - Fix use-after-free/double-free in sequential page_records realloc
    failure: replace with malloc+memcpy+free pattern.
  - Fix section_size computed from before section header position.
  - Add NULL checks for get_tracing_file(), calloc() padding, and
    trace_dat_options_offset assignment on write failure.
  - Use goto out_free on record allocation failure to avoid leaking
    accumulated page_records entries.
  - Replace direct read() with do_read() in read_proc_kallsyms() to
    handle short reads correctly.
  - On fwrite failure, set trace_dat_write_failed and continue parsing
    so that perf.data processing completes normally.
 
Testing (new in v2):
  - Add shell test covering conversion, trace-cmd dump validation,
    sched_switch event verification, and --force flag behaviour.
 
Documentation (new in v2):
  - Add documentation for 'perf data convert --to-trace-dat', covering
    usage and supported options.

v1: <a class="moz-txt-link-freetext"
href="https://lore.kernel.org/linux-perf-users/20260608125951.90425-2-tshah@linux.ibm.com/"
          moz-do-not-send="true">https://lore.kernel.org/linux-perf-users/20260608125951.90425-2-tshah@linux.ibm.com/</a>

Tanushree Shah (5):
  perf/trace-dat: Add trace.dat export infrastructure
  perf/trace-event: Write trace.dat metadata sections during parsing
  perf data-convert: Add perf.data to trace.dat conversion backend
  perf data: Add --to-trace-dat option for converting perf.data
    tracepoint events into trace.dat format
  perf test: Add test validating trace.dat generated by 'perf data
    convert --to-trace-dat'

 tools/perf/Documentation/perf-data.txt        |   7 +
 tools/perf/builtin-data.c                     |  43 +
 ...rf_data_converter_tracepoints_trace_dat.sh | 173 ++++
 tools/perf/util/Build                         |   2 +
 tools/perf/util/data-convert-trace.c          | 264 ++++++
 tools/perf/util/data-convert.h                |   4 +
 tools/perf/util/trace-dat.c                   | 883 ++++++++++++++++++
 tools/perf/util/trace-dat.h                   | 114 +++
 tools/perf/util/trace-event-read.c            | 307 +++++-
 9 files changed, 1790 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/test_perf_data_converter_tracepoints_trace_dat.sh
 create mode 100644 tools/perf/util/data-convert-trace.c
 create mode 100644 tools/perf/util/trace-dat.c
 create mode 100644 tools/perf/util/trace-dat.h</pre>
        </blockquote>
        <pre>Hi Tanushree,

I tested this series on a ppc64le LPAR.
Setup:
  - 16 CPUs, 64K page size
  - Base: torvalds/linux master at 9437ee8b6cf6. 
  - perf built with libtraceevent, trace-cmd 3.3.1
Applying the series:
  Patches 1 and 2 applied cleanly. Patch 3 failed on a context mismatch
  in tools/perf/util/Build, because the lines after data-convert-json.o
  have moved on master. I added the one line by hand:
    perf-util-$(CONFIG_LIBTRACEEVENT) += data-convert-trace.o
  Patches 4 and 5 then applied cleanly. The series is probably based on
  perf-tools-next, so this may only be a base difference.
Results:
  - perf test -v trace-dat ("perf data convert --to-trace-dat" command
    test) passes.
  - perf record -e sched:sched_switch -a -- sleep 3 gave 496 events.
    The converted file is read by trace-cmd report with no warnings.
    Event count, per-CPU timestamps and sched_switch payload text match
    perf script, and trace-cmd dump shows 16 CPUs and a 64K page size.
  - A larger run with sched:sched_switch, sched_wakeup and
    sched_process_exit under perf bench sched messaging produced 171873
    events (23 MB). All 171873 events converted. The flyrecord section
    is about 11.9 MB (about 180 pages over 16 CPUs), so the multi-page
    path was exercised. Event count, payload text, CPU numbers and
    timestamps match perf script, and timestamps never go backwards on
    any CPU.
Observations:
  - trace-cmd prints timestamps rounded to the nearest microsecond,
    while the default perf script output truncates. The two differ by
    1 us on about half the events. The converted timestamps match
    perf script --ns after rounding to the nearest microsecond, so I
    don't think this is an issue with the conversion.</pre>
      </blockquote>
    </blockquote>
    <font face="monospace">Thanks for checking this. The file stores the
      timestamps in<br>
      nanoseconds: trace-cmd report -t prints the same values as<br>
      perf script --ns. As you noted, the two tools simply print them to<br>
      microsecond precision differently, so no change is needed in the<br>
      conversion.</font>
    <blockquote type="cite"
      cite="mid:68fd369c-ccf5-4992-8ff0-1acf1470aa0c@linux.ibm.com">
      <blockquote type="cite"
        cite="mid:bb2d77d7-fb98-451c-b3fd-5a4d9b865282@linux.ibm.com">
        <pre>
  - The saved cmdlines, kallsyms and ftrace format sections in the
    output are empty. The task name of the first event can show as
    "&lt;...&gt;" in trace-cmd report. Is this expected for this version of
    the series?</pre>
      </blockquote>
    </blockquote>
    <font face="monospace">Saved cmdlines: at record time, perf copies
      the kernel's<br>
      saved_cmdlines table from tracefs into the tracing data of<br>
      perf.data, as it is at that moment. The kernel only fills this<br>
      table while tracefs event recording is enabled, so a plain<br>
      perf record -e &lt;tracepoint&gt; usually leaves it empty. In that
      case,<br>
      task names show as "&lt;...&gt;" in trace-cmd and KernelShark. For
      sched<br>
      events, the libtraceevent sched_switch plugin registers the comm<br>
      from the event payload, so only the first event of each task is<br>
      affected. Other tracepoints are affected throughout. If the table<br>
      is non-empty, it holds only the tasks the kernel saw while tracefs<br>
      recording was on, so the task running at that moment (such as the<br>
      perf process itself) is not in it and also shows as "&lt;...&gt;".<br>
      <br>
      A possible follow-up is to build the table from the COMM/FORK<br>
      records in perf.data when it is empty.<br>
      <br>
      <br>
      Kallsyms: this is expected. Since commit 6e5259e9b5b7 ("perf
      tools:<br>
      Stop copying kallsyms into the perf.data file header"), perf
      record<br>
      no longer saves /proc/kallsyms in perf.data and writes an empty<br>
      section instead. perf script resolves %ps/%pS addresses at report<br>
      time, using the symbol tables available on the host (typically<br>
      /proc/kallsyms), so it prints function names. The converter has no<br>
      kallsyms text to copy, so trace-cmd and KernelShark show the raw<br>
      addresses for such fields, for example: for timer:hrtimer_start<br>
      <br>
      Ftrace formats: at record time, perf copies the format files of
      the<br>
      recorded events from tracefs (events/ftrace/&lt;event&gt;/format)
      into<br>
      the tracing data of perf.data. Only the ftrace-system events that<br>
      were requested with -e are copied. For sched:, irq: and syscalls:<br>
      recordings no ftrace event is requested, so nothing is copied, the<br>
      section is empty, and no ftrace events appear in the output. With<br>
      -e ftrace:function the section is populated.</font>
    <blockquote type="cite"
      cite="mid:68fd369c-ccf5-4992-8ff0-1acf1470aa0c@linux.ibm.com">
      <blockquote type="cite"
        cite="mid:bb2d77d7-fb98-451c-b3fd-5a4d9b865282@linux.ibm.com">
        <pre>
I have not tested HTM, CPU hotplug or SMT-off recordings, or error
paths such as a full disk. I will follow up if I run those.

Tested-by: Tejas Manhas <a class="moz-txt-link-rfc2396E"
        href="mailto:tejas05@linux.ibm.com" moz-do-not-send="true">&lt;tejas05@linux.ibm.com&gt;</a>

Thanks,
Tejas Manhas</pre>
      </blockquote>
    </blockquote>
    <font face="monospace">Thanks<br>
      Tanushree Shah</font>
  </body>
</html>

--------------6H2F89FnhiG8dtnsl31iO1a0--


