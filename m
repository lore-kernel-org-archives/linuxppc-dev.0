Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52E3606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWDRO6yK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSr5TTfz3c90;
	Tue, 22 Dec 2026 06:53:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882780;
	cv=none; b=YkzgoU6hhvMLNIJnO6pO2u1Fk8Zwy97kkisqInzt3/FKwtCmjfsNMjrf9xJzQmHvcSDYwCYnvqmJwrzzu88gcd4w+ZSDjkBbsQsYlHOhP2wYzwtOc3gHFcWpfd22ti8/tOyS+aIlqNm4nc3Ca/TIGp1tPyN4NKbRhNyxx5QCudQ5YYv/klZ9yPuuuOvHaX2I0jx1qdaHHvNAfFK9hFWQBSzLxhHjvLQ+rqpcjvn7BZpsGY46k2MqeplzDmM0xTBwd9lS/3x7Y+0KP66ERBj4En0RQzc3soKrNzpsR1egpmDPs+94HpEoIbHGsGE5BBNplTtwA7qs4RLf5KmGJMtFMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882780; c=relaxed/relaxed;
	bh=d3nCsjFT0/2WqcUdqKFtY4zH94I7sWUA5dhpz5EfbQo=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=a38zyJUq6d0UCv78Ec4zi4E9vZV3mpNm4MrE04WdEwKg8hp0zl92fO2fJ4aS8SGEjvH0L3ViWmq0X44eCCkS7Nnr+Veh7LyYLw4iBNNbPfz5+KZ5IjOYfsbccf/XzL/cL29fjgFFs78Scc4/3AMUBxAqKnWArY5Reh4VoKTuzJ1cS8VNJheqc9ItzebLW6GelQonz9/AMBPfzr2OPBr1+ASFdQ5/CiR5tcUPd3Crlf3K03g1s8p9unNReMC4p8A6yVKPo9gW+rBsj2ox/cOzFGY0KjyDWlcHkDvdS3Er02lnBxNXoFWiefPHtP08Fh3Nw6KVP9U1mWExiY7rvBCz4Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWDRO6yK; dkim-atps=neutral; spf=pass (client-ip=209.85.215.179; helo=mail-pg1-f179.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWDRO6yK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.215.179; helo=mail-pg1-f179.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSr1F2Zz3c4l
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:53:00 +1100 (AEDT)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so20466a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882777; x=1798487577; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3nCsjFT0/2WqcUdqKFtY4zH94I7sWUA5dhpz5EfbQo=;
        b=oWDRO6yKvkLNmde1MVqZrxJwn7iqC5DAte1mYc8b82cRTSGJ3OUWW/ekU03B+yeZuR
         1sH3QomLb0jw0U3YBtK180KuRWUHEfoytLkcaZ9Vpi9/XfCo8dRpZ9JUAh25nv+y3dec
         W7D7FuwF/Jvzbpm/JoKFBGvzkiGrhVbqcse2n++fr1bPhRfgxTRkacw2wSieiFN3fT5d
         oni5MLNNr3Gz9M80aeGQHBAb2CsfRrA4jhcKs6f7PD84hHmVmiqlWih7gZxVIaWd4aoR
         hvSghkQDagX6SiUB4euIg/n1hhebS/RdCf2Rtrfvi7QCUbVnzfet5KAo9d2E1147RziR
         rPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882777; x=1798487577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3nCsjFT0/2WqcUdqKFtY4zH94I7sWUA5dhpz5EfbQo=;
        b=AvEbkRYsZM0OfLkDOyqrZeAhT192wq4Fg+otIuFgMiiADVjMHlUPKHIhKnOiurFOfo
         NHKriAjsnI4nix0/MfdGduyauFlEmXPZTNCj39z7d8+S71oYuS5LoBRh08D/0orVDjSq
         uCi+NKEv4fUFdC4TUgJOpp4euTUNJd47wfrQ9VbZIXtE6M5fTwPUjlfnEjjRg4y+7Vqh
         w9FBOLZDm/bI4zmW5sLFFGwmLI8uUTcbvvyfbXLvnKFHfRGCjx8YqEWiiQq9g9F0s7ut
         6MQ3JBX46BQcOchhRTHfJ+oLTRc2o2bpgKvc++7KnA2Mqi30AL/Z5ueRSZ6tTTuF6DCB
         YBuQ==
X-Gm-Message-State: AB4q+uFxHLEUhGNUSR4Z+nwLcurGmy9nZlAiE7CpGdBvdTS2ZXqwtlbp
	E5k1oUmY1BtdDparX1/hrw/HQyLGMgvABD1SWnBNxF9N4xoerL9Ai4rG1ejF3g==
X-Gm-Gg: AZFdTZf/Mknuucl6NC/dqfYVZBeued4zxYKu4lXYUGvCCa5eMQPp6/scYb8i/E2VYyT
	rmIdnBcqoTabTiXAM/fKjS2dc0b/tsQu7ksb4BvqK7xNQ3rQRzo2wnKq+sasUG16Gxd3AkmsU8I
	wbbmOr+9dC7uoROA45wtawTLdqCBmZel9ACnnrys/wyOSNx0LvpokpdP2vDsyPKuW+4KLj1Hawg
	1P0f864/5Fr6O6qaF825dKIjENKl3l5z8uGfiqHx4B4Gdzh1CpPK1s0zrLINQaDh0np7GmS7BVu
	RYvotvZKALa7SnM0QmTCYTll4N2NBYxdKLNxSia+HUCZAdWiZWvglOCgVtWC2IyWvvIdBENsq8j
	Qjy2aIkWXXx6fG0HkfCAkjnQfdwj43ZJxJP3bNZrT0pXU9WJl5OjsncCiowVNy/cERZHFUk5Yux
	suYqxelZ9dVnYqpqaI074nfa8AiQwE/hm/dI9nQ2YfDzND6UG6C86MsGYo0hO1zOshh1+jMWH/p
	d1gm4AnlI62297LxASfdPccotLH/JiDd6OZfihIGQk6LsrpxUmV3LnpoD7vDGFz9MFuZhpcm9OA
	ndy80Kb/jYcZ7OLcTQ8RGhjoP3Vt9S6ghBmh5fkwj5tnQRiFtKMhrtM=
X-Received: by 2002:a17:90b:5249:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b9b3891b53mr5941133a91.4.1797882776765;
        Mon, 21 Dec 2026 11:52:56 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:56 -0800 (PST)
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
Subject: [RFC 10/10] pseries/papr-hvpipe: Annotate locks for Clang context analysis
Date: Tue, 22 Dec 2026 01:21:20 +0530
Message-Id: <ae9141565e08aca6b9fa68256f114499e3e5f2ed.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 22 +++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 8841286361c6..d49b518e334b 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -20,10 +20,13 @@
 #include "pseries.h"
 #include "papr-hvpipe.h"
 
+/* Protects hvpipe_src_list and hvpipe_status of each source, also from IRQ */
+static DEFINE_SPINLOCK(hvpipe_src_list_lock);
+
 struct hvpipe_source_info {
 	struct list_head list;	/* list of sources */
 	u32 srcID;
-	u32 hvpipe_status;
+	u32 hvpipe_status __guarded_by(&hvpipe_src_list_lock);
 	wait_queue_head_t recv_wqh;	 /* wake up poll() waitq */
 };
 
@@ -41,8 +44,8 @@ struct hvpipe_event_buf {
 				/* with specified src ID */
 };
 
-static DEFINE_SPINLOCK(hvpipe_src_list_lock);
-static LIST_HEAD(hvpipe_src_list);
+static struct list_head hvpipe_src_list __guarded_by(&hvpipe_src_list_lock) =
+	LIST_HEAD_INIT(hvpipe_src_list);
 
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


