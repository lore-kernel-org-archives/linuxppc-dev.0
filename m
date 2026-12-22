Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3342F606A687
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+0wUnnx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrpn56TCz3bgq;
	Tue, 22 Dec 2026 21:24:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935089;
	cv=none; b=fyAgvAIVekIx3GYvygXMeZqgm0wZ5cwuog2Maevd6nBfYAosD3rEcrAaPYDXIYszmPs0U3y0fzBsE194gHvUGX0tse40Sw8PSjepfqbketVZI3HVW0esksD83OwH7JFegy4FOPJ8usMot8HHu53XvngX4XPyEpAcyf66JOS+qr7BlpyInAALOIeOSegv5Cs9dcZrDPZnBu8UIfDrTVKr2LnuIxuUdvH2u8qpvhXMP9Balvu61g1JK/88Yf8ctcNT9Hb5Wx61r2SPOLo7q9BE62Q9eegB5hI/L1EDkGr/ifM/vLBSv+hNaN23hqr/E036dA88G+uxd3OoOljrLJ7qYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935089; c=relaxed/relaxed;
	bh=FgTQ/LvyZ7vpRJUgMlsDRjbNduI35r9aZlFDvsHcROc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=lmTrCUr2nkI5/r09agF7O/5z7nahjyZfyUV9EaDq75TtobcL2/KbyCuFU2yMFLt1YNJbHoPn9ihpBVLdZwGFqsz0bvU3ku1StaMe9IS285+yOmWGzsSqyI9s65p1qbAYlO1LBr9uOdlSBpTVleuZmnOsi+axZfV6HAiGttYx8SFdnTlZTuQ0zzOMNPoPtpM7gEOALM2nkEkl9FkpnCBNuUm+/TZX3PssKpGSrCeIPy0uKY+f4KmdbG7j3ue+ksQ3HSefNoODV15JbWOn6CtEydyXq3xJ2OpXmrOmailcQXmFn/t2BkKq/pLLxeA2+2snlXz3v7+f6r9swAlR/TMPew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+0wUnnx; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+0wUnnx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com [IPv6:2607:f8b0:4864:20::1036])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrpn0T52z2yk0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:24:48 +1100 (AEDT)
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so121217a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935087; x=1798539887; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgTQ/LvyZ7vpRJUgMlsDRjbNduI35r9aZlFDvsHcROc=;
        b=i+0wUnnxf9m8lbJQl1ozZCSi5crOZrHsXclchrI2X1uMIhBl13biuSILKIn4rTcwBY
         dv+yTfCwNlkPpmmkm4hEaErsJpNkO48uuSdc1QVHWxxM4VPvp1evZA4NmtsYCxr1CCfB
         7QlbH2moCxJCK0HM3FIioN5yRQimJJq7FmPU1iNoBmJAUiWeOLbLTjK/+lrMhrS0aHDN
         vD4/e3/LKsZBWgfmQquiRiYrU8ig82eGmtK3/J2C/Mm+olMLOtYdQHsl0s6CjDFaQm8i
         OMI1LNlv2FQe7ZXdIeOvjj79GUsyTmXHdvMymUyyRFaaoEfXvHTjW8Aall184FpMVYNJ
         gUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935087; x=1798539887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FgTQ/LvyZ7vpRJUgMlsDRjbNduI35r9aZlFDvsHcROc=;
        b=kVY330LpXSLAnNgyZtOlDUvL1l1cMvnlLy59owRSg41oV9bZl2GcHLNCq+aFsG25QV
         TRoH3ahxT3bseHeLwRITyB+K2bKclNejxUqvIU5cS57CjhjB9K+I0TEa6Yxh/cGSRXpM
         W8fZol6/aj9A2M63FTc74Y9vhWB8Q0/eOcEDqZbNAyV9mD1BpP7azhjneeoD7IuDqEOg
         6ri+B/pNHC9hN07GXFHylSkocZxqAljdPhg8jPF2eyc89n8m5Nly81ljOT8SKaetyEuh
         EWQ0/UyFzX2xqHw26YDeZddiDhaWDx5C1a4Kh5q1wy2KD/gyXS+rIsCdEYgcZoAfHPiC
         M9aQ==
X-Gm-Message-State: AB4q+uGz7lCSieB/25+prOBUqd9CPNCmiyyHQ40PFpmfOo40o6fJy1Rj
	z36egORXRtahd41G6g7n5PMblO90YJOYHdD8Whc3/2pG6+kOYGt1+EXQN3fInw==
X-Gm-Gg: AZFdTZewW+2zx74GtiILuFsCiXrd/kQqmikiULpCujrouUTnkuQzIU8n5yCCLD9U/Tg
	bZ58ZJj8MFQpOp4NDIfU11mLri3uDHBebsJjocroF7H5TfEZm13fCpnfBHVFsljGm6OeJojuugv
	ubV2JKeY3Ht8XWBNNytz2cAKBlI/L+7QC0E5y+pUqKecpUfSAX8e6Z4Y6AX6ysRVn+6jQ5nI0Vj
	2TcNqaYji+vJdWjMICRlXZNMAZxu0WxsZjp2v13odQnjlij8iVAzmPPnoIv9tY9ErDfrjjbBvWa
	ZVxN1CMElyYcdh5QMaGERdLxtJu26gsWEbPEM2V5l2dmXRNUp46ps3Cqj1o8eVVZ9M/DjHANu+D
	4DxBnmYU1A/dsuo0ARmKKfzCWs4widnanwCxjeSRznMUWDXbRIJWMry8By53p0gS4+4fwFsGZHu
	9tbbeYlwkH5Wnoy0GQYBHQNLtObzisbRhda0UOvAqnelLaY/BrECUrmiTm2MJM8IIUdRvliwsPR
	ETrvQwAk1cmSZ3Q43k/Dn4h7PAU6/4XFswI3o0S5DMPR3xpi8tvGQOIC1Y5wjZW127x4TSZLTaZ
	5XF7S3MpnemvCF7kjot1kYMOrWpk0Kml7JY2Xtu+Zm5ca3IlxdKRlJE=
X-Received: by 2002:a17:90b:39a7:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3bbbb4c6ad5mr1014887a91.26.1797935086624;
        Tue, 22 Dec 2026 02:24:46 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:46 -0800 (PST)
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
Subject: [RFC v2 01/15] powernv/memtrace: Fix error handling in memtrace_enable_set()
Date: Tue, 22 Dec 2026 15:53:48 +0530
Message-Id: <c45a3a6b041660b3ffae3a03023f109d871ca6d7.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write to the "enable" file should either set up the trace memory or
leave nothing behind. If it fails midway, the memory which was already
taken from the kernel should be given back, so that the next write
starts from a clean state.

memtrace_enable_set() does not do that today. The memory stays
allocated after a failure. The next write then leaks it and can also
write past the end of the newly allocated memtrace_array, because the
entry count from the failed attempt is never reset.

Fix this by giving the memory back when enabling fails midway.

While at it:
- Size the array by nr_node_ids, as a node can come online meanwhile.
- Fail if no node could provide the memory.

Fixes: 9d5171a8f248 ("powerpc/powernv: Enable removal of memory for in memory tracing")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 6aa578e6348d..18fd3f03114e 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -133,10 +133,10 @@ static int memtrace_init_regions_runtime(u64 size)
 	u32 nid;
 	u64 m;

-	memtrace_array = kzalloc_objs(struct memtrace_entry, num_online_nodes());
+	memtrace_array = kzalloc_objs(struct memtrace_entry, nr_node_ids);
 	if (!memtrace_array) {
 		pr_err("Failed to allocate memtrace_array\n");
-		return -EINVAL;
+		return -ENOMEM;
 	}

 	for_each_online_node(nid) {
@@ -159,6 +159,12 @@ static int memtrace_init_regions_runtime(u64 size)
 		memtrace_array_nr++;
 	}

+	if (!memtrace_array_nr) {
+		kfree(memtrace_array);
+		memtrace_array = NULL;
+		return -ENOMEM;
+	}
+
 	return 0;
 }

@@ -279,7 +285,7 @@ static int memtrace_enable_set(void *data, u64 val)
 	mutex_lock(&memtrace_mutex);

 	/* Free all previously allocated memory. */
-	if (memtrace_size && memtrace_free_regions())
+	if (memtrace_array && memtrace_free_regions())
 		goto out_unlock;

 	if (!val) {
@@ -287,12 +293,11 @@ static int memtrace_enable_set(void *data, u64 val)
 		goto out_unlock;
 	}

-	/* Allocate memory. */
-	if (memtrace_init_regions_runtime(val))
-		goto out_unlock;
-
-	if (memtrace_init_debugfs())
+	/* Allocate memory and give it back if that fails midway. */
+	if (memtrace_init_regions_runtime(val) || memtrace_init_debugfs()) {
+		memtrace_free_regions();
 		goto out_unlock;
+	}

 	memtrace_size = val;
 	rc = 0;
--
2.39.5


