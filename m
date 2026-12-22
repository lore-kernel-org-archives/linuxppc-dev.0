Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8E2606A33B
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/nlIDta
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrpl2T95z2yl0;
	Tue, 22 Dec 2026 21:24:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935087;
	cv=none; b=DBeLZjX4yCJZDk1qUw4fcU4QbwlRDkC8EqwsmwLIPGyoNq0rsWK0oghjiR/1Zdp/6MVYZtFtBKZL7/Eiyo/aYLs46TEPYAY7lFxgBcVtgiAVVSy4fXT5cMdji0wjfhIYVzCorwJyrgcOdKN+lXpeXeLpvq4OvAtAyUFZrXEFIpCFs7U2c8uhJgZIeff0C/QDu34w2RoCulpSWt1cOw5f+z5zqc/K7IXgqp0vQsV/pf5Q9uWajVrMxOSLuCTnZQXBamvBJ51i9wIYh0ivMoPnHeDUeDmlMQatdRlQ0JYqUkMxN7oWm2mXf3s8j7S1Ok46CMd1D5Mcu8p5U/aN8HAqng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935087; c=relaxed/relaxed;
	bh=peVQCl4D3LKDHosBYPfKQBmT4Ot8ZG+3l3TZXMAPEWA=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=Zpzc655loHAYH5WBXbG3mBYaSwJrQp9v0B7KhhBWxrJcsmNEiLhG/nnd2C6BRRMABWG/TqiTzhY397EidZAiNQKPrfFT1Lu6Kwt9lUlYmhXYOs8owMPSI4WyzUMRWKALGaWjHKMdtkj9mcNvAT7mBC6QLIUMLvYT8IConcJWISjvtDJe/8ZtHHlF+cJVc6tNXFx3ucOgTkAMQ1mEZbgJpPVlBHbgI+5ZrUiiuGaaGxFCO4ffWlHqgAdsmpn78vSRQeUj1QaU7LYi/qHjqAA39oarYt2lkFgYzMekowfRNfG7bV1LRNULDEnBKBwkk21dNJBY2pX1B5YMGPlJiTsH7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/nlIDta; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/nlIDta;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com [IPv6:2607:f8b0:4864:20::102c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrpj67kVz2yk0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:24:45 +1100 (AEDT)
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so418332a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935083; x=1798539883; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=peVQCl4D3LKDHosBYPfKQBmT4Ot8ZG+3l3TZXMAPEWA=;
        b=h/nlIDtaG2LF9s7SPufSpb1RcSTJlyHbDSsYWq/YfDrzIlziGdvadFuEpLZbghQ0Xz
         awwIjmCYsz7vZjIWa+BdvX20rj0VyQXoP/IVngIzKaA4XDpDdw1Q/bwb37P6OG/kSFW1
         w1hSw298UvmBKFeVMafYCxT9mLCtzZcDNNP/dh5erRffvElqVMf10ClEtJnj14v+Iw29
         E3Bq8njPpX57/AyUQVzt/DbTlukj8erpiUHwr5R6/sGp/g5Cn32bIZp46Q8I2tF1M28p
         Km3j+MUWRmJFh8DyF2UC25SbCnVWLRRawoUcHEG6zIzfTVoJ1hOC9oJWAyz+ipTs3aWQ
         MC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935083; x=1798539883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peVQCl4D3LKDHosBYPfKQBmT4Ot8ZG+3l3TZXMAPEWA=;
        b=fP3LJw+RgPSjjRUpYc0/79x3gvQzlVbrhFj90Srlm/1Q+344wtw/oWI/NKRk82ToEN
         lTBzbIdqQF1fsl0LQlbhGBStI/RlWiE5JT2PkJkLarDfOVSYy1evaz63S/wxOd7600yi
         idKFWFzxkkDCN66ss5q3M4P7QAXOkPkxa9z2h0JZI6Y+2VfXoJOgdhXcWYGIIf4h1Adq
         QQOPpPrgg12ZvqdrxrCSnBRtx3Skrhn39rta5zbqUt+N6sR7YBqXn75AqAef1QorGDuW
         WTr9k6X9YlDU+Aie8D6EVy5/MLw9jThRBgftuaVoER3TJzkcRRVoR0y3HX2+L4Wgp9TR
         K4AA==
X-Gm-Message-State: AB4q+uGLtBksjSOtAxXU/1TTq/Eo6ZOyvTrZvV9XJgyMHVirbqtQqmgy
	UApaDCty8fVH/uH3wnRnQTc60F1RIewFC/izlgLh1M5pES2Xm6XF/EEU6YGEqQ==
X-Gm-Gg: AZFdTZf/QMXXKYz1xD0/CkCxtp66o+ryg8cQrZHOEC4mMbbJhE+ORk8KMUWbhbl9A42
	R1NB2YbhgBpVB3nqbQzP7Pz8AerQxxtQdD+3TqV8VutokzEDcyFmg6ooo2HlT5cZvSzV5L7QMAq
	tLKHxE3xp7c/NFcNehCLO7yCqXtLl3x6fy4K2Ti/zAAKmApOV5hp8F5VKC6ax9kMdb/YdXLmqQQ
	fRlLpySwFFSyasFbv8nfxQMyVcPGQvAT5ezYi0f7Trdvul+B6VA14JKfb9GIIU9zUo+oPkVqQXx
	Li8xOiPVdhgzEziCPunhH74cCUjJIqHlSDXkbdX+e18guvQQFGdgwL/SgIfy0Cgy2QG1Vxp4Zm5
	mj55tWfzwXH3Bzq5aEf0ZcHeVUrZZnap701KEVkJ5JZegJpLCFbgyAIwiMeDHfbIZJm7nJM/7dB
	uCAmRzMWUUQIn+rJlbOBSXEircTctf0p7kWGTjDEqDljwiWuee0kD4Acvc6Aif4QQoFh9DnkphQ
	yxdrXm9Vg3mPr8luG2aKzpmDlNgU/XNhLqiY/eEq7o1RQT/fH6whRq2lFSifHfX9AFFheFl6vhU
	SWmIf5CL+K1kbdZPLRHSCNBTKm+UQ3pQOPGa5GL1dE8mHa9f/bU2sds=
X-Received: by 2002:a17:90b:55c8:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3bbbbbc902amr1448421a91.62.1797935082990;
        Tue, 22 Dec 2026 02:24:42 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:42 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 00/15] powerpc/memtrace,papr-hvpipe,papr_scm: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 15:53:47 +0530
Message-Id: <cover.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In part-1 [1], we enabled Clang context analysis at directory level for
arch/powerpc/{mm|pseries|powernv}. That work enabled the checking at the
function level for these platforms/subsystems and had discovered few real
unlocking bugs.

This series continues that work further at a per-lock basis. This series
starts with memtrace, hvpipe & papr_scm drivers and enable Clang context
analysis for the locks it uses, by annotating those locks and the data
they protect.

This work has also uncovered few other bugs in these drivers.
Posting it for early review. Meanwhile, I will test it on real PowerPC
hardware as well.

Note: This series is re-based on linux-next master branch.

[1] https://lore.kernel.org/all/cover.1795147055.git.ritesh.list@gmail.com/


v1 -> v2:
=========
1. Addressed few Sashiko review comments in Patch-10
2. Added papr_scm driver's lock annotations to the series

Ritesh Harjani (IBM) (15):
  powernv/memtrace: Fix error handling in memtrace_enable_set()
  powernv/memtrace: Fix cleanup order in memtrace_free_regions()
  powernv/memtrace: Don't free the trace memory while it is in use
  powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
  pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
  pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
  pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
  pseries/papr-hvpipe: Hold the RTAS lock for ibm,receive-hvpipe-msg
  pseries/papr-hvpipe: Remove dead code and a few misc cleanups
  pseries/papr-hvpipe: Annotate locks for Clang context analysis
  powerpc/papr_scm: Fix the bounds check in pdsm_cmd_desc()
  powerpc/papr_scm: Don't look at struct page in the MCE handler
  powerpc/papr_scm: Read the health bitmap under health_mutex in flags_show()
  powerpc/papr_scm: Drop the lockless list_empty() from the MCE handler
  powerpc/papr_scm: Annotate locks for Clang context analysis

 Documentation/ABI/testing/ppc-memtrace       |  10 ++
 arch/powerpc/include/asm/rtas.h              |   1 +
 arch/powerpc/platforms/powernv/memtrace.c    |  81 ++++++---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 180 +++++++++++--------
 arch/powerpc/platforms/pseries/papr-hvpipe.h |  21 ---
 arch/powerpc/platforms/pseries/papr_scm.c    |  59 +++---
 6 files changed, 212 insertions(+), 140 deletions(-)

--
2.39.5


