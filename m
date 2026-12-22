Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0495D606A686
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmRp5zKZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqk5Jdtz3cVK;
	Tue, 22 Dec 2026 21:25:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935138;
	cv=none; b=UrOrtSHwsnJ4XNEWKAzbPfiCR6+c+mm3Nd0VzDH6B8dml5FHvn0yY7+hy/ley5P2inxRJffjSKrkFY7oSxI1NE3yg4ngMXJAmPfa5Wpyp1giM9mk8fK2A+cxFNO5MNzWLTyAJHxRpWo6TFlzy3pKjK7a94rm915GbUt8S2s8120Vz4NPzFv+O2M+7pKYwqd29MdLc88294mAK/xK94so8JMkmmurpZWJjABnV7q9zkZI9NquzjnXEWz9K3er5O2wkrqve8ueA6wmQZ/jlvxT/LN1yxzq6ovM05+RSzBH0XvimQbnXJws5KU3+sNA9kIilV+hJY4Urjm4Noh320TI9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935138; c=relaxed/relaxed;
	bh=rByJaDdWPPvgL2ZbEOzSOLZrgUzfw/Iq4DVG8OnWpBI=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=cqOL57ShElZjOhjclW1R52/UFh+REDlqBefNJeFZFtwvf3I4o0WVUvuyMyb+8ltVOdNOCi7WlLF87t+e+8aXWImmI1Q3YAv/XHICmj5HFjPFhH1jH1uJrx6IL/CaF7j2P4GYD0IvS+ZMH1fKYHCMghAEeVlQSu7YN6BK1u+ph/Sr83X6JPIAhJh9Ll8kQ7603RKdw/VuNMcl4QTn+bEzc/cJe11xanHvU5Sx2Ppe6fHBQXdeZmJ8946WrGJOlXwZe3HUQMb+RHnUvc8FrBq5XYloaaAuc3Bwb1cfGRjNgu8PLE8+MpHUkfiKgLfZmjACVtndMCGaSZxlKS8AL9ngRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmRp5zKZ; dkim-atps=neutral; spf=pass (client-ip=209.85.215.180; helo=mail-pg1-f180.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmRp5zKZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.215.180; helo=mail-pg1-f180.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqk0FKGz3bhG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:38 +1100 (AEDT)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso315017a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935136; x=1798539936; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rByJaDdWPPvgL2ZbEOzSOLZrgUzfw/Iq4DVG8OnWpBI=;
        b=HmRp5zKZ99ZrSFNonIH4sZ6x7pf1Rie5IV2qHOxu22nZUE2kPejWOrEKk2uZ7NShn0
         7zvuOHqeY8QG3ktqD3mOHQTuQtTZFiePWPCa8KU2J3lumh0bhmJcAWHMl4+NfTIXD28I
         l0NLEvyUl60eCBaPEfw66yTdnXnEDeoHUR5p4gTwNPzefy5nUHja7bQyGX5LcHzGWbEV
         iG0C64ojY/3PVadLXj/xcj9pPdAcHbDloGBPE36GhjZDk7BF1t9wPQndaOwEkeKXFip5
         lq0AWtbfb22nU0n9yWlCCIpsq6OgeJSkEu0a7ducYCrVNIxmDi+yQYV9UGiYMVnFgpOS
         FX4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935136; x=1798539936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rByJaDdWPPvgL2ZbEOzSOLZrgUzfw/Iq4DVG8OnWpBI=;
        b=006cTL/RDUhE0j8Anpgxl7KVKoR8/FTi4PvXthczafLZ6WheyL49M42hPmOanrGIwC
         IcoDC+jeTb9ruzLGfdAuXRCGIGYK72OGDWgJce8+skfvLhTVUHj9cuz42iQxv5ckxuSJ
         KuUv4ra4gUJyn01sSJRS7iIkiJYO64zjGcDpwgbAw9ReI08E2aT475cy0FNvhIaS4bfd
         wyEXxHNPnl7tZLQZeaWYHbhcQIEaRq8dC/IOFcBteHbD2t0ID0eQPib/Tt39mbsSAvVO
         kJeeGlgxPQKTMnh8NSodVgxFJkcmYsMd7aHmnrDtrGrPc9VbapWlDFeAA3ftWOpa995C
         K6DQ==
X-Gm-Message-State: AB4q+uHSgNbT6XsFw/3duG3HmIdSZnARtDJjKmI4wmrlx4KuITmH2sJK
	OB3eqTYYhU3BjmEX77uqTQlHlLE12xFOhVH6ao7RjVgbDfH1SuFBgJMoDDdKfQ==
X-Gm-Gg: AZFdTZcuq1UansO+MSQmM156OB+XqE6l3IoQQr3naOtcsI/pyhPvSSmsXqJ5km9/lF8
	gzwt6QBplt5iAfCp6zmRvcagH7QSdcfXvHl9te1nUpNwMeF4BteWggD/nyOwfEAZAM37ndzSDVZ
	y0Tn4Y8QsQ6Pk+W5TLGi4Q9rcq1wFhYSvCz35CKlOeragBD2Rwzy0NmxyqaH8JG6cGZq7B+HKFg
	B8IC6oPpXEYmkxcC8cNLLUtVIVd2pheyttApqBBcanc6G67BunBtwFkFGLwH6Bm9kRj+CD/u3xK
	PQGmS1UPdo2ELppzvSjugwkwk1O4n73kpFmYxLIG0bzF3+xmW8typLzCtqbIG7w/7BqPpp/VbLf
	Sa+ot08yfmAFgjUbF9IcBD4pxBBIZnj2mskaFQFtfESj8ule2/LKzM4HNJhCkju3c++6NF04yiU
	3wD7dUyP4kkYHkWrmMl/Gxk7cWDF+JNkAFsfRuhOhMRrvQ9s7UsIvWEgmgrzvnhh4BIWLDhmG6G
	O1Oyqd7BtYrb5L+XfBzfwOwH1QViDmgt6KsV8g40XNGCR4HqIxjXzWTKJ8hFHjy5/GeWVcomEM+
	Y48kvaAqT2EpXDWpI0RJCEoL3w2f0zkx81AjYV9JrpekFqFdhtRwuPMtTwneTeHQn+LVbPQtDe9
	d
X-Received: by 2002:a17:90b:540d:b0:3b9:8904:e355 with SMTP id 98e67ed59e1d1-3bbbb422ad6mr1355235a91.26.1797935135545;
        Tue, 22 Dec 2026 02:25:35 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:35 -0800 (PST)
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
Subject: [RFC v2 15/15] pseries/papr_scm: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 15:54:02 +0530
Message-Id: <4314cd0e7f93df7dbe9a7a43e734d18ce3da9280.1797933993.git.ritesh.list@gmail.com>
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

This adds Clang context analysis annotations for the locks used in
the papr_scm driver i.e.:

- health_mutex: This protects the cached health bitmap of a nvdimm, the
  time it was fetched and the inject mask which is applied to it.

- papr_ndr_lock: This protects the list of nvdimm regions which the
  MCE handler walks.

Two places access the health data without health_mutex. Mark both
with context_unsafe():

- health_bitmap_inject_show() reads the inject mask with READ_ONCE().
  The mask is always written with WRITE_ONCE().

- papr_scm_nvdimm_init() queries the health before the nvdimm is
  created, so nothing else can reach the nvdimm yet.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 28 +++++++++++++++--------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index b9efdb667740..607b0d154cc8 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -49,6 +49,10 @@ struct papr_scm_perf_stats {
 	struct papr_scm_perf_stat scm_statistic[];
 } __packed;

+/* Protects papr_nd_regions, the list of regions which the MCE handler walks */
+static DEFINE_MUTEX(papr_ndr_lock);
+static LIST_HEAD_GUARDED(papr_nd_regions, papr_ndr_lock);
+
 /* private struct associated with each region */
 struct papr_scm_priv {
 	struct platform_device *pdev;
@@ -68,16 +72,16 @@ struct papr_scm_priv {
 	struct resource res;
 	struct nd_region *region;
 	struct nd_interleave_set nd_set;
-	struct list_head region_list;
+	struct list_head region_list __guarded_by(&papr_ndr_lock);

 	/* Protect dimm health data from concurrent read/writes */
 	struct mutex health_mutex;

 	/* Last time the health information of the dimm was updated */
-	unsigned long lasthealth_jiffies;
+	unsigned long lasthealth_jiffies __guarded_by(&health_mutex);

 	/* Health information for the dimm */
-	u64 health_bitmap;
+	u64 health_bitmap __guarded_by(&health_mutex);

 	/* Holds the last known dirty shutdown counter value */
 	u64 dirty_shutdown_counter;
@@ -86,7 +90,7 @@ struct papr_scm_priv {
 	size_t stat_buffer_len;

 	/* The bits which needs to be overridden */
-	u64 health_bitmap_inject_mask;
+	u64 health_bitmap_inject_mask __guarded_by(&health_mutex);
 };

 static int papr_scm_pmem_flush(struct nd_region *nd_region,
@@ -121,9 +125,6 @@ static int papr_scm_pmem_flush(struct nd_region *nd_region,
 	return rc;
 }

-static LIST_HEAD(papr_nd_regions);
-static DEFINE_MUTEX(papr_ndr_lock);
-
 static int drc_pmem_bind(struct papr_scm_priv *p)
 {
 	unsigned long ret[PLPAR_HCALL_BUFSIZE];
@@ -497,6 +498,7 @@ static void papr_scm_pmu_register(struct papr_scm_priv *p) { }
  * health information.
  */
 static int __drc_pmem_query_health(struct papr_scm_priv *p)
+	__must_hold(&p->health_mutex)
 {
 	unsigned long ret[PLPAR_HCALL_BUFSIZE];
 	u64 bitmap = 0;
@@ -1074,8 +1076,9 @@ static ssize_t health_bitmap_inject_show(struct device *dev,
 	struct nvdimm *dimm = to_nvdimm(dev);
 	struct papr_scm_priv *p = nvdimm_provider_data(dimm);

+	/* Context-safety: lockless, the mask is written with WRITE_ONCE() */
 	return sysfs_emit(buf, "%#llx\n",
-			  READ_ONCE(p->health_bitmap_inject_mask));
+			  context_unsafe(READ_ONCE(p->health_bitmap_inject_mask)));
 }

 static DEVICE_ATTR_ADMIN_RO(health_bitmap_inject);
@@ -1214,6 +1217,7 @@ static int papr_scm_nvdimm_init(struct papr_scm_priv *p)
 	struct nd_region_desc ndr_desc;
 	unsigned long dimm_flags;
 	int target_nid, online_nid;
+	u64 health;

 	p->bus_desc.ndctl = papr_scm_ndctl;
 	p->bus_desc.module = THIS_MODULE;
@@ -1240,9 +1244,13 @@ static int papr_scm_nvdimm_init(struct papr_scm_priv *p)
 	 * Check if the nvdimm is unarmed. No locking needed as we are still
 	 * initializing. Ignore error encountered if any.
 	 */
-	__drc_pmem_query_health(p);
+	/* Context-safety: the nvdimm is not visible to anyone else yet */
+	context_unsafe(
+		__drc_pmem_query_health(p);
+		health = p->health_bitmap;
+	);

-	if (p->health_bitmap & PAPR_PMEM_UNARMED_MASK)
+	if (health & PAPR_PMEM_UNARMED_MASK)
 		set_bit(NDD_UNARMED, &dimm_flags);

 	p->nvdimm = nvdimm_create(p->bus, p, papr_nd_attr_groups,
--
2.39.5


