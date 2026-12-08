Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6A3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 03:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ivCDmxr+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkhPf0qzJz2yjg;
	Wed, 09 Dec 2026 14:38:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1246"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796773658;
	cv=none; b=JYJKi5YemFGLwDQQ7rIFgeh3VJkjoCJ65bWIJIVym8eA160E31ikrQl9Q/0Cx/u3Y639kZ+MQbO9URwOD2UeTRu85jp4mNxH6N4VMkWfpXoY88NZWgG80UVfCrp3+0CucWa21SDxIbfk7NLIuKAPftEy8QNJYbUbCFLF7b1c0O6QbIR+mb1pyLryVH0TzSySrvX3AjvB/KCN2IUxOoVAhiLCjQk3ZOL4LE/0ma22EUUdqk4222d+d2yj7ppIpD7B2LTXxbKCK7Vhlw7hdx9gIzWsIbithhcXVZbyJLUR1bJc1rAL2rMSD8lyWHvbB8rSC8RK1pWeH0CMhQU7MecrDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796773658; c=relaxed/relaxed;
	bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=PxB40FDKxP007+e/mEm7qBu3CCsW2HpZdD4m4JBsU3UxU28+J48GeQcg0gLTdu77ypaFIHkViK7u3Dm74wyA/VgeFSSTJtpoDXC7qIt5HLYaFKhVqom9+1FIrIkQfOm0r5I+j2JT0jLQ1y3YZMv/Uk2ki2OF6W0iPY0lA2nj8sUDpXsA6OClbarkSr+oTnmEtNTaNm7iyVPTN3r0wsJ+0O5rdw9YRJvFJwfMT2bYJbDZFyA0himdtLk92yPG1Q50rI8vs/0BNJxAFS8NKfERaqd8pPn33LYltoQqSAQLg179j8k1PRIz3/hA+BOMwI9YhwDLahJ2FnteoLP5QaboEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ivCDmxr+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1246; helo=mail-dl1-x1246.google.com; envelope-from=3fjcyawukdaujqpnslttlqj.htrqnsz2uuh-ij0qnxyx.t4qfgx.twl@flex--elkin.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ivCDmxr+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elkin.bounces.google.com (client-ip=2607:f8b0:4864:20::1246; helo=mail-dl1-x1246.google.com; envelope-from=3fjcyawukdaujqpnslttlqj.htrqnsz2uuh-ij0qnxyx.t4qfgx.twl@flex--elkin.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1246.google.com (mail-dl1-x1246.google.com [IPv6:2607:f8b0:4864:20::1246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkbHY29KWz2y2h
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 10:47:36 +1100 (AEDT)
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so784807c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 15:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773653; x=1797378453; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
        b=ivCDmxr+F99fTD/KmxHe+q4cx0CMlmFftw6wvhWyCT7t50PRpgzNwySvMikvb6Ptqj
         0UlUhQB6RBY/NcUYN5N+7E0nIelfKNYWJ44Id/E2xAPaGEOJsXN4+O0bEo7aGyDpKdkT
         W0Vvdm5z3ALOGS6X8CG1hdJ2Q0aVd9gxjGh2Mt4SJMSzFvrRxGn34kpcUygvGbA7RdLa
         HlrJzCztNnb4mgwgxcl0Kk48Ox6XGMf/zYDALSUqzI1nfP1R4TmfEd2Cdb6KFOGNoOrc
         p2wX63xZBbPnYncsS9G74qzXhOD2S21dCLMVCv+FCZLFy2DKR2nLPsdqfJOfHlhKAkdx
         /kxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773653; x=1797378453;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
        b=QpYCDXLuAUtnyN3TfmJVEsMRMZVGm8WVT+wrn0wEETAeKDIE4FEj7nnuUtQjQSWYAw
         t7EApAqAjtXajxAm9jUWTBvyEqY5c9B3CK6vP+1oCD2xMY3HB77GEYvaHDhqIBxi0MAs
         DZXh8c7yKqnrNOgkP6BKZiEoefAYjMCC/zLdFjTAjYBnlMFV6LNtDu5zyPdVi4KLGNvr
         jv1Mhu5jCI5xyPfdqsBrONZh9ZIwVZ27UbuSHDIUTx/HTVj2TqFyQFkJCg2tACYMhHIm
         R0loM678lC2axURDGOfGAR2YPp+P0nRB4Bz4RSw35HHc4UsWfhmLECGC+ALQu+grTSOL
         fx2Q==
X-Gm-Message-State: APuU4Z/zpig1EawgRowZ7IkB+ehpqpQuynP9Fa1FbWPW4i/mWhSKlvhB
	1EyKoOU2cqnsUc77UiJqE2BEIbBd6/Lu2itqa4FBZLzA2gj3HTPtTV2Jm/+fKB2ZMEB3aO6yWFb
	rIA==
X-Received: from dleb3-n2.prod.google.com ([2002:a05:701b:4243:20b0:1b2:3edb:a716])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1b5:ed25:1252
 with SMTP id a92af1059eb24-1b5fe8139admr588645c88.8.1796773652511; Tue, 08
 Dec 2026 15:47:32 -0800 (PST)
Date: Tue,  8 Dec 2026 23:47:31 +0000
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
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234731.1916602-1-elkin@google.com>
Subject: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hvc_alloc() uses atomic_inc_not_zero(&hvc_needs_init) so only the first
caller invokes hvc_init(), without serializing concurrent or subsequent
callers. This exposes two crashes in hvc_kick():

1. hvc_init() assigns the return value of kthread_run() directly to the
   global hvc_task before checking IS_ERR(), leaving an ERR_PTR() in
   hvc_task on failure (or briefly publishing a task that is then
   stopped if tty_register_driver() fails). A concurrent hvc_alloc()
   (or a later caller after hvc_init() fails, or an interrupt calling
   hvc_kick() from virtio_console) then passes an ERR_PTR() or NULL
   hvc_task to wake_up_process().
2. While the first hvc_alloc() is still inside hvc_init(), a concurrent
   hvc_alloc() skips hvc_init(), registers its console, and can reach
   hvc_kick() while hvc_task is still NULL.

Create the kthread unstarted via kthread_create() into a local variable
in hvc_init(), publish it with smp_store_release(&hvc_task, task) only
after tty_register_driver() succeeds, and then wake it with
wake_up_process(task) so khvcd cannot miss a concurrent hvc_kick()
wakeup while hvc_task is still NULL (if tty_register_driver() fails,
kthread_stop() cleanly terminates the unstarted kthread). In hvc_kick(),
order WRITE_ONCE(hvc_kicked, 1) with smp_mb() before loading hvc_task
via smp_load_acquire() and checking for NULL so Store-Load reordering
cannot stall a wakeup.

Fixes: 3e6c6f630a52 ("Delay creation of khcvd thread")
Fixes: f76a1cbed18c ("hvc: ensure hvc_init is only ever called once in hvc_console.c")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/tty/hvc/hvc_console.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/hvc/hvc_console.c b/drivers/tty/hvc/hvc_console.c
index 45d090bf090e..cdacfc29b5d8 100644
--- a/drivers/tty/hvc/hvc_console.c
+++ b/drivers/tty/hvc/hvc_console.c
@@ -312,8 +312,19 @@ EXPORT_SYMBOL_GPL(hvc_instantiate);
 /* Wake the sleeping khvcd */
 void hvc_kick(void)
 {
-	hvc_kicked = 1;
-	wake_up_process(hvc_task);
+	struct task_struct *task;
+
+	WRITE_ONCE(hvc_kicked, 1);
+	/*
+	 * Order hvc_kicked = 1 before reading hvc_task so a concurrent
+	 * hvc_init() startup cannot miss the kick; pairs with
+	 * smp_store_release() / wake_up_process() in hvc_init().
+	 */
+	smp_mb();
+	/* Pairs with smp_store_release() in hvc_init(). */
+	task = smp_load_acquire(&hvc_task);
+	if (task)
+		wake_up_process(task);
 }
 EXPORT_SYMBOL_GPL(hvc_kick);
 
@@ -1014,6 +1025,7 @@ EXPORT_SYMBOL_GPL(hvc_remove);
 /* Driver initialization: called as soon as someone uses hvc_alloc(). */
 static int hvc_init(void)
 {
+	struct task_struct *task;
 	struct tty_driver *drv;
 	int err;
 
@@ -1035,10 +1047,10 @@ static int hvc_init(void)
 
 	/* Always start the kthread because there can be hotplug vty adapters
 	 * added later. */
-	hvc_task = kthread_run(khvcd, NULL, "khvcd");
-	if (IS_ERR(hvc_task)) {
+	task = kthread_create(khvcd, NULL, "khvcd");
+	if (IS_ERR(task)) {
 		printk(KERN_ERR "Couldn't create kthread for console.\n");
-		err = PTR_ERR(hvc_task);
+		err = PTR_ERR(task);
 		goto put_tty;
 	}
 
@@ -1048,6 +1060,10 @@ static int hvc_init(void)
 		goto stop_thread;
 	}
 
+	/* Pairs with smp_load_acquire() in hvc_kick(). */
+	smp_store_release(&hvc_task, task);
+	wake_up_process(task);
+
 	/*
 	 * Make sure tty is fully registered before allowing it to be
 	 * found by hvc_console_device.
@@ -1057,8 +1073,7 @@ static int hvc_init(void)
 	return 0;
 
 stop_thread:
-	kthread_stop(hvc_task);
-	hvc_task = NULL;
+	kthread_stop(task);
 put_tty:
 	tty_driver_kref_put(drv);
 out:
-- 
2.56.1.987.g2ec0ab4260-goog


