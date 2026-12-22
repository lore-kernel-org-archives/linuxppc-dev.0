Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBF3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2kAGB9a
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrqP5mr3z3bf8;
	Tue, 22 Dec 2026 21:25:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935121;
	cv=none; b=UE+qFyQ0ww/Ra4PPP35nys1dvaPH7AJXbAj82g+UdCMHQtMFjH5j7ODdPFIebT+nhfIBtSpeOJRTIXIVzxqZzMQ6qzWwaSawbMwTDU6ZAxisreRmGrfWM2zcTRt3D40dNq8u4u2/D+JXmZs9g8uwhDJho68EdmYEgWsFqoDt9LPXlUrcgvipiazdNmd2E19RCIxuTvbq14tHKskCPmk7Y0O61DCz2PY8bu3wPSFKtp+ggZAkD4Ik1UY/QHIsuBwpYelQDL9Kyu2v+z63lWMQ5E9WvHKIlK4eoiJzJHKCUMRkgVpQZ5Zxi6CXbxMzt/097mq+eCkCDFOtTFb9Hdq2lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935121; c=relaxed/relaxed;
	bh=vWK0APV3G1IdVMG792mA1nllt0tcJ/LxAG3SQm6lAb0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=MdoPLmeBBlvzRJK4kBHykcrwy2J5xQEAQq1Wz6jVEFxsxMhVi3BvIvY7wezPOZmcyUsI/SjJmkmo5Jm1zlzKVoxtGoQQ9uVt65sRNR69kf3IMbR9xWjA5tCFaTdTd10VKxwuXY0Fy8g+AaEsbbUaqtmHS9sIUw4oMIXi99cSr2wGbSMc44pbNFzHZfLASMXsVjD6RYbb/VMsdVY4MH+H/8IMEQJmXGGhJNjWDEZjvdHVX7TYJ+wUtF2p2n5eGzG4hZyfIiB5irY3cjRIoV2raXm3WtTxgLy58aYikxiPHhgjd5JB9l8i3Ol1Y4EdkeB9Z5nhwraiRHYl5qbff/A6IA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2kAGB9a; dkim-atps=neutral; spf=pass (client-ip=209.85.210.178; helo=mail-pf1-f178.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2kAGB9a;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.210.178; helo=mail-pf1-f178.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrqP1Nkbz3bV5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:21 +1100 (AEDT)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f262056765so332358b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935118; x=1798539918; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWK0APV3G1IdVMG792mA1nllt0tcJ/LxAG3SQm6lAb0=;
        b=m2kAGB9aE26EdfU2AOEk/g9/MbQyx1h5vqYpASvQ+1o1/UQ0amTm1Xxb+iippNff6l
         35ceGl73Ck9YYblkkKaBv1dgVqQJSr+m5k3O9pktZVdFPAfKwu+lXn5GTC/dI/yV73bX
         JpXINKlp4rtKsbwgeBVIv0zdL5+RVKTAC9c09Wu+ipphhtiw02JRSsVfYzmyipqNAkxw
         iyWIHvvqz8KjM4g9JNATNYUPniWb3e9ULnjGUOwq681VaRwW0wyNP72mOO4dunsGsNDY
         Ynh/aeuuPdTlovgjlfLxMkVWJ58jeoqJMfNi8rR43xKLaTu68OuOxegKLmRct5O2JZkG
         aEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935118; x=1798539918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWK0APV3G1IdVMG792mA1nllt0tcJ/LxAG3SQm6lAb0=;
        b=ry4WJ1d9KI9EMq/ahLwsNnmHvV7t+lDF5lYZDEXdoQsPa5wkliLdxwxECmfJJ7246Z
         FCASQhCoDSEXCfrZrZw0BM8zYjObDubzFbXpGSt8Xo0JGi/B6fn9nG0T9/v54bHhvK51
         lN8RidIiIlUABsIVgFf42zRdBXJBqvBgMBEkSpp1/s1fFMCs3xCwVAfsTmMPYmAWgv2E
         +Z0hnS4Um6wUjX+0shV9Pccx5IPjJ/LKT/q8uJxcuwJ1yH1oBOL9g8BhDMeBziugqJKE
         umZhuzGcpOIYWQQdUBDz6g6hHG5bGf1yoTBiBfDYXVbVl8S02YrWfKDgk7yAWtcj25qj
         065g==
X-Gm-Message-State: AB4q+uGCqCL1IkxoGeKAzWipSCreKk7i4MhnS4AmRwQ+QeRL7l+oOlH7
	a254naujliV4i/kjtCuxcLRD72PU+HdiJcQ4HNAOxFMDsoKRi66Z+oft8UQHDA==
X-Gm-Gg: AZFdTZfSWAodeXXVRBHl3yt+gW3LXdZmE8AzQCawQXYr67Zr5WiK39wlMkBXYGXLjf7
	h6+oyPBUFQ5zlAz3836CEMaWY8Tu7wfszOvLNHVs3wp/sqR82hetRKM9shBQ2kJ0tmapzmhcp+l
	NAviOdDdzgKVZlN5df40RSh3urC08DOkZLAHzWnxNrW/fAS0DKo6PPUui/xi23JETE/Hj7zN79v
	Y6VUYuRKWp2+y3fbCZxccUj1dK/yPpljFcmW3wvGlUHoxT4rVo0Epwj+/agR+KN3/Bli2044UFf
	bb5e4eL8zJ5zBQ1Q7O3B7NpzSa0OOTqcwJuyfOouqzRM9ylKLnMk8lnpMoi7ZELUB+EfSArWJX9
	kkmEfDbmkojy6QN3L80CG6ORmoAPpiVDeirwkZAK9u0oOWPtBOaWKO58afJL4tf/8JniX1Amc5A
	Dc77D2yduXjXPQ9kaiZCz6+joLOPeMLv+12B7e2cFD4lxXaW552TyZ9B6E1pIwWyB8AatMTR6NZ
	y6gIAsuqzUnZcpiC0nasalDZgXabz0ixCs0RCx5IpGnewsOw1EqzkKjtTve9cxNK/AfGJln95tf
	vYNq7ZTdku2xQegVHdgAbZRYx6bw2tidSaGyQpzQa7P3ygbZ/UQljeM=
X-Received: by 2002:a17:90b:3c84:b0:3ba:c5e7:94ea with SMTP id 98e67ed59e1d1-3bbbb4b9309mr1290693a91.46.1797935118345;
        Tue, 22 Dec 2026 02:25:18 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:17 -0800 (PST)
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
Subject: [RFC v2 10/15] pseries/papr-hvpipe: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 15:53:57 +0530
Message-Id: <44a25cbdf05214a4c08d20840e76c7b221e43f94.1797933993.git.ritesh.list@gmail.com>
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
the papr-hvpipe driver i.e.:

- hvpipe_src_list_lock: This protects the list of sources and the
  hvpipe_status of each source.

- rtas_ibm_{send|receive}_hvpipe_msg_lock: These serialise the send
  and the receive RTAS call and must be held while making the call.

poll() reads hvpipe_status without the lock. Mark that read with
data_race(READ_ONCE()), because poll() only needs a hint there. The
IRQ handler wakes it up after setting the status, so poll() looks
again if it has missed an update.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 24 +++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8841286361c6..b0c2f49a3502 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -20,10 +20,14 @@
 #include "pseries.h"
 #include "papr-hvpipe.h"
 
+/* Protects hvpipe_src_list and hvpipe_status of each source, also from IRQ */
+static DEFINE_SPINLOCK(hvpipe_src_list_lock);
+
 struct hvpipe_source_info {
-	struct list_head list;	/* list of sources */
+	/* list of sources */
+	struct list_head list __guarded_by(&hvpipe_src_list_lock);
 	u32 srcID;
-	u32 hvpipe_status;
+	u32 hvpipe_status __guarded_by(&hvpipe_src_list_lock);
 	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
 };
 
@@ -41,8 +45,7 @@ struct hvpipe_event_buf {
 				/* with specified src ID */
 };
 
-static DEFINE_SPINLOCK(hvpipe_src_list_lock);
-static LIST_HEAD(hvpipe_src_list);
+static LIST_HEAD_GUARDED(hvpipe_src_list, hvpipe_src_list_lock);
 
 static unsigned char hvpipe_ras_buf[RTAS_ERROR_LOG_MAX];
 static void papr_hvpipe_work_fn(struct work_struct *work);
@@ -97,6 +100,7 @@ static bool hvpipe_feature;
  */
 static int rtas_ibm_receive_hvpipe_msg(struct rtas_work_area *area,
 					u32 *srcID, u32 *bytesw)
+	__must_hold(&rtas_ibm_receive_hvpipe_msg_lock)
 {
 	const s32 token = rtas_function_token(RTAS_FN_IBM_RECEIVE_HVPIPE_MSG);
 	u32 rets[2];
@@ -143,6 +147,7 @@ static int rtas_ibm_receive_hvpipe_msg(struct rtas_work_area *area,
  * @srcID: Target source for the send pipe message.
  */
 static int rtas_ibm_send_hvpipe_msg(struct rtas_work_area *area, u32 srcID)
+	__must_hold(&rtas_ibm_send_hvpipe_msg_lock)
 {
 	const s32 token = rtas_function_token(RTAS_FN_IBM_SEND_HVPIPE_MSG);
 	s32 fwrc;
@@ -183,6 +188,7 @@ static int rtas_ibm_send_hvpipe_msg(struct rtas_work_area *area, u32 srcID)
 }
 
 static struct hvpipe_source_info *hvpipe_find_source(u32 srcID)
+	__must_hold(&hvpipe_src_list_lock)
 {
 	struct hvpipe_source_info *src_info;
 
@@ -427,6 +433,12 @@ static ssize_t papr_hvpipe_handle_read(struct file *file,
 	return ret;
 }
 
+static bool hvpipe_event_pending(struct hvpipe_source_info *src_info)
+{
+	/* Lockless hint for poll(), the IRQ handler wakes it up on an event */
+	return data_race(READ_ONCE(src_info->hvpipe_status));
+}
+
 /*
  * The user space waits for the payload to receive.
  * The hypervisor sends HVPIPE event message to the partition
@@ -452,7 +464,7 @@ static __poll_t papr_hvpipe_handle_poll(struct file *filp,
 	 * If hvpipe already has pending payload, return so that
 	 * the user space can issue read().
 	 */
-	if (src_info->hvpipe_status)
+	if (hvpipe_event_pending(src_info))
 		return POLLIN | POLLRDNORM;
 
 	/*
@@ -460,7 +472,7 @@ static __poll_t papr_hvpipe_handle_poll(struct file *filp,
 	 * hvpipe_event_interrupt() wakes up this wait_queue
 	 */
 	poll_wait(filp, &src_info->recv_wqh, wait);
-	if (src_info->hvpipe_status)
+	if (hvpipe_event_pending(src_info))
 		return POLLIN | POLLRDNORM;
 
 	return 0;
-- 
2.39.5


