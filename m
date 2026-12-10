Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B491606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCSfrbEz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jljS91Zwvz2xfK;
	Fri, 11 Dec 2026 06:28:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796930937;
	cv=none; b=FUnhNuZR6bPzfmv44kCnY3cwhlrA0iksTgQOOIeuVQTZ226s3dVBWM+2a5pNvV8hrFjZoijbXSiVfP0oInu++KzbE0ii5H+pgJplotZzl95r4fBvohfWFwRdkX2OjS37GmZxqjEto1fkYM89nTN4Mqq7Jd5NYZgt79SpUU54LQhz6NsiWfE89TamZlBfXF+QZ/YMtHMAjLgcKy7HMOMb0xqWUKcCHarP0bgAg9wUVRCUU7fpLoKrmcgL9kucHWp1iRKP/T3wIFJKjCmRQwaJE0q3eBG9XhQlV0tQTb9iB5ayesz67tYcK7eXLePhG62zgxOMtfKFRDqhkmIUQId/OA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796930937; c=relaxed/relaxed;
	bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=CujpeayiutH1NkUnllAC3tx2j97AjH72IZRXraocnH+NteDh9NV3On4alpuL7AlLJjbeeNfId1/trI0YYzoQdmJ/Yzojo827aWNxkoduGFRimVGx5DD+y7wb8iecD1RnsLj8W545e5fow/9/GaSnQ3u8osnnRLIqtSyPnX/nnRRZvt45Ik1ph+ZsZI9+N5Dc4kfN3Z9c9Ns6aiyf1mzahrUMnxvb5Wf/RHAOzqATwlZlU9OU5Ru8Nj09CMFtAi1XULdCzZeohvOhcMNMGyrQpwCCx5Ma4nDsaTei267FZvFW19mKvXD4aDcM9f4UKIvnRmOrxvrRiLE4eZJZ1Pv1yA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCSfrbEz; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCSfrbEz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com [IPv6:2001:4860:4864:20::2c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jljS82rRnz3c00
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 06:28:56 +1100 (AEDT)
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-4d113bb814eso33105fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930934; x=1797535734; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
        b=gCSfrbEz8AXq3pFQlwUhM3IQEv9HAJNWq60iMx3IBX3+wqYQvDLVVJgE8RXWE+ZBuH
         PaygNab4JyARHBU4bvMKaMXHElMG+1RichIuS2A/gbgMUjjl6v6pcUf18za0a65iMgRX
         PmxGSQi54FjW/k3KxHn/L7A5ccB86VAms6i4IFgHRzfWkrsGNAEQnFKt+gy79kTZzGbs
         cnTsVnnwnHeUIXvRS1h3AXUyjhMQ/QTfoNNPjoSQPalSA4caMm3Cc4BGVheFD1eZPfVw
         cI6eCwaOGLVflfn+uj/4hWASrfPnNXB5cQ3vr6mzzFaphl0HFoXmrv6ereexYTN0h+pI
         3M2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930934; x=1797535734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
        b=G3r5fZtW1MRWVNRTmTU61OXuU/7tn+/NKngb0esySeAeqLqqs1UP3dUW4LwxsOwNcK
         n/jUcI18w7ETfNa8ezPh7L6ou5BeOZdTKD18OF2KvP4bYt7fKEj9EwlXjATihy6LlFkD
         3i7oLuvXbyhWOI/LWWTPEquJgrQhGrP4lp93mdeUgZHggXuUoE0RFW4ctE08L5ZtUv6o
         Xe6YNhePyK+OCrXnGSDYopSuKt+RNqrALNH3YrIy4IoiG2+r1MsJaYLnh/Ltk/A5jTDB
         WlVnd2q52dGogDoYm+5zfckH3YGZgeRJ2lVQ33GxW1RHy4yW1K/5e14N3jOMHtjewAAC
         HpKw==
X-Forwarded-Encrypted: i=1; AL+hErFKKdjwLISESDdH7JDU4t/DReEbVF3rrqQqagFz5cqlVhTcz6mo1PChcLwepV9wYIkHUm6aThfi/u+A60w=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH50fjcxbWebJdYjRY2OIsfLvExFvP8Kf/KR3xVf+6gIcmoZnF0
	IJN0FTRPFMR4jy9ZaiKfU8SebHWjAvCFIW+gfhqhUL3UmX6CPgAUzEqi
X-Gm-Gg: AZFdTZeCF+N7z67HuIT45X/c5emFja0cMzxOMehCN9Za7nBjDAhs01TE/8+2s9TrDTR
	I94Le2W5cqnwosq7g0XP2FqYSY4Owk5IZeCw52b7IpbwSoZbeE1yF2jMd3SZWlzY/BnfhPMix36
	/1OMc5jvwOSFcQPF0/X+T2ucNGYl0i3AVVVNVB26ZmgTAto/xMPrQ2cCg/BhXqSNKhuR8zWS0Sj
	4tGoVuDfsyfMjGF/7bq7YQWZ351M8F5BVeh33veRFUy/+jCY4tvtWrRgwO2MrOh+goUq8E3QA87
	e5jFnIJOJf4i4am9Xcg5MrtCmolznQO4vU5erM9NwXL39hagb+foyS7Q3+QiT2nAn7f4/0FvVDH
	MwR8r2d7HT3xuZyyT53GDfF5Eh9/90E8PZLcuSYnsGptglIggo5S8IbW+WgKQUGDkFUOZ6pYPhC
	vNUhR6Nz7NTckHqZiRPXl9FraFfj5e0c9Aln00PCdK/6TX0Zkfu8EuoGSFGr3A8z5mdujxbhObM
	Reh8qAKrqJcQNQbmIln2tE/E9EO1mkizOlgssUMT9h96FaColzYDb/dFg1QB5j2EoNOk0cQFzZ8
	6bp9Eccd1PPT9DyNWsvblvRPuFu2+gvk+VNh+ho3/04zlIqXYYHfvu/tK6OKl9RUyanAPmtgN8R
	87OlE+T+njrLSrC1MCUGZxXfgozXmMNLQ53Rxi28b10ObWG/wu8mA+fVxuHDTR+j8E5sUur5Vzu
	qWiyV/T7OhN488jkOB5Op6H2KECICwtaCb4rFZKGpe+NOtd+KMPHlzf54hd8ofAVixPGWFEI8Db
	FOA
X-Received: by 2002:a05:6870:6b06:b0:48f:e0f6:bd51 with SMTP id 586e51a60fabf-4f7af5dc1d3mr2655503fac.38.1796930934222;
        Thu, 10 Dec 2026 11:28:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:37 -0700
Subject: [PATCH v2 7/8] io_uring: allow device commands to use unbound
 workers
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-7-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A command that waits for a physical device can occupy a bounded worker
while unrelated file I/O waits for a worker. Let file operations opt
their blocking uring commands into the unbound pool. Keep the existing
classification for regular files, block devices and other commands.

For a linked command, the preceding request can install the fd or
populate a registered file slot. Look up the file when the command
becomes runnable and use the same file for worker selection and issue.
If the lookup fails, complete the command with -EBADF. Cancellation can
walk a link without looking up files it will never use.

Run an unhashed successor directly on the current worker only if it
belongs to the same pool. Otherwise enqueue it on its own pool.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/fs.h  |  2 ++
 io_uring/io-wq.c    | 15 +++++++++++---
 io_uring/io_uring.c | 58 +++++++++++++++++++++++++++++++++++++----------------
 io_uring/io_uring.h |  3 ++-
 4 files changed, 57 insertions(+), 21 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77..9cba4d013d30 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1985,6 +1985,8 @@ struct file_operations {
 #define FOP_DONTCACHE		((__force fop_flags_t)(1 << 7))
 /* Never changes and is never removed, readdir of a directory takes no lock */
 #define FOP_IMMUTABLE		((__force fop_flags_t)(1 << 8))
+/* Blocking ->uring_cmd() may wait on an external device. */
+#define FOP_URING_CMD_UNBOUND	((__force fop_flags_t)(1 << 9))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..717a224ec056 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -193,6 +193,15 @@ static inline struct io_wq_acct *io_wq_get_acct(struct io_worker *worker)
 	return worker->acct;
 }
 
+static bool io_worker_can_run_link(struct io_worker *worker,
+				   struct io_wq_work *work)
+{
+	unsigned int flags = atomic_read(&work->flags);
+
+	return !__io_wq_is_hashed(flags) &&
+	       io_work_get_acct(worker->wq, flags) == worker->acct;
+}
+
 static void io_worker_ref_put(struct io_wq *wq)
 {
 	if (atomic_dec_and_test(&wq->worker_refs))
@@ -679,9 +688,9 @@ static void io_worker_handle_work(struct io_wq_acct *acct,
 			kcov_remote_stop();
 			io_assign_current_work(worker, NULL);
 
-			last = io_wq_put_work(work, &linked);
+			last = io_wq_put_work(work, &linked, false);
 			work = next_hashed;
-			if (!work && linked && !io_wq_is_hashed(linked)) {
+			if (!work && linked && io_worker_can_run_link(worker, linked)) {
 				work = linked;
 				linked = NULL;
 			}
@@ -1113,7 +1122,7 @@ static void io_run_cancel(struct io_wq_work *work, struct io_wq *wq)
 
 		atomic_or(IO_WQ_WORK_CANCEL, &work->flags);
 		io_wq_submit_work(work);
-		if (io_wq_put_work(work, &linked))
+		if (io_wq_put_work(work, &linked, true))
 			io_wq_free_work(work);
 		work = linked;
 	} while (work);
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d8491f86e480..9320d3d1d6b1 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -358,20 +358,10 @@ static struct io_kiocb *__io_prep_linked_timeout(struct io_kiocb *req)
 	return req->link;
 }
 
-static void io_prep_async_work(struct io_kiocb *req)
+static void io_prep_async_work_file(struct io_kiocb *req)
 {
 	const struct io_issue_def *def = &io_issue_defs[req->opcode];
 
-	if (!(req->flags & REQ_F_CREDS)) {
-		req->flags |= REQ_F_CREDS;
-		req->creds = get_current_cred();
-	}
-
-	req->work.list.next = NULL;
-	atomic_set(&req->work.flags, 0);
-	if (req->flags & REQ_F_FORCE_ASYNC)
-		atomic_or(IO_WQ_WORK_CONCURRENT, &req->work.flags);
-
 	if (req->file && !(req->flags & REQ_F_FIXED_FILE))
 		req->flags |= io_file_get_flags(req->file);
 
@@ -385,11 +375,27 @@ static void io_prep_async_work(struct io_kiocb *req)
 		if (should_hash || (req->flags & REQ_F_IOPOLL))
 			io_wq_hash_work(&req->work, file_inode(req->file));
 	} else if (!req->file || !S_ISBLK(file_inode(req->file)->i_mode)) {
-		if (def->unbound_nonreg_file)
+		if (def->unbound_nonreg_file ||
+		    (req->file && io_is_uring_cmd(req) &&
+		     (READ_ONCE(req->file->f_op)->fop_flags & FOP_URING_CMD_UNBOUND)))
 			atomic_or(IO_WQ_WORK_UNBOUND, &req->work.flags);
 	}
 }
 
+static void io_prep_async_work(struct io_kiocb *req)
+{
+	if (!(req->flags & REQ_F_CREDS)) {
+		req->flags |= REQ_F_CREDS;
+		req->creds = get_current_cred();
+	}
+
+	req->work.list.next = NULL;
+	atomic_set(&req->work.flags, 0);
+	if (req->flags & REQ_F_FORCE_ASYNC)
+		atomic_or(IO_WQ_WORK_CONCURRENT, &req->work.flags);
+	io_prep_async_work_file(req);
+}
+
 static void io_prep_async_link(struct io_kiocb *req)
 {
 	struct io_kiocb *cur;
@@ -423,6 +429,17 @@ static __always_inline bool io_assign_file(struct io_kiocb *req,
 	return !!req->file;
 }
 
+/* Device commands need the actual file before io-wq selects a worker. */
+static bool io_prep_iowq_file(struct io_kiocb *req)
+{
+	if (io_assign_file(req, &io_issue_defs[req->opcode], 0) ||
+	    !io_is_uring_cmd(req))
+		return true;
+
+	io_req_task_queue_fail(req, -EBADF);
+	return false;
+}
+
 static void io_req_queue_iowq_tw(struct io_tw_req tw_req, io_tw_token_t tw)
 {
 	struct io_kiocb *req = tw_req.req;
@@ -456,14 +473,13 @@ void io_queue_iowq(struct io_kiocb *req)
 	/*
 	 * The file is looked up as late as possible, as it may be the result
 	 * of an earlier request of the link. This one is up now, and what kind
-	 * of work it is depends on the file. If that fails, leave the error
-	 * handling to the worker.
+	 * of work it is depends on the file.
 	 *
 	 * Not for a splice: whatever it writes to, it may wait for its input
 	 * for ever. It has to remain unbound work that isn't hashed.
 	 */
-	if (req->opcode != IORING_OP_SPLICE)
-		io_assign_file(req, &io_issue_defs[req->opcode], 0);
+	if (req->opcode != IORING_OP_SPLICE && !io_prep_iowq_file(req))
+		return;
 
 	/* init ->work of the whole link before punting */
 	io_prep_async_link(req);
@@ -1585,7 +1601,8 @@ int io_poll_issue(struct io_kiocb *req, io_tw_token_t tw)
  * hands out the next request of the link then. The caller has to make sure
  * that cancellations can find the latter before it calls io_wq_free_work().
  */
-bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
+bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
+		    bool cancel)
 {
 	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
 	struct io_kiocb *nxt = NULL;
@@ -1604,6 +1621,13 @@ bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
 
 		mutex_lock(&ctx->uring_lock);
 		nxt = io_req_find_next(req);
+		/* A predecessor can install the command's fd or fixed file. */
+		if (nxt && !cancel && !nxt->file && io_is_uring_cmd(nxt)) {
+			if (io_prep_iowq_file(nxt))
+				io_prep_async_work_file(nxt);
+			else
+				nxt = NULL;
+		}
 		mutex_unlock(&ctx->uring_lock);
 	}
 	if (nxt)
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index c8592f4ef510..1019e30717ea 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -206,7 +206,8 @@ int io_do_iopoll(struct io_ring_ctx *ctx, bool force_nonspin);
 __cold void io_iopoll_try_reap_events(struct io_ring_ctx *ctx);
 void __io_submit_flush_completions(struct io_ring_ctx *ctx);
 
-bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked);
+bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
+		    bool cancel);
 void io_wq_free_work(struct io_wq_work *work);
 void io_wq_submit_work(struct io_wq_work *work);
 

-- 
2.53.0


