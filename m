Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAD1606A33D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVzAPOO+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq6VL0PYBz3cM8;
	Wed, 16 Dec 2026 19:27:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797409657;
	cv=none; b=G7T70vYPSRUYmPoWs3RJPM5FCMze7rovqqDEcozCDyKaXkAEt8EfGNauW0aZS4w5oC/5j5U1Dm3P04+9HLxvpy/s7j9cpjN56F2S9rPhYwtX3YZxt0LuV7ZmucvuX66PH2snUWtQI8aEgCIKpUmKSJz2oqkWgPDlNq7gmMGPaghUxYoxnGh1Zi+df0+Wr6v/IZT7oWvEW1z6y5MekZNipr2I6JQdKAeOvX/bJO2fJpvx9GXilZ+NOjpPd+AAfrc63fejt0K83Y//uWbtG0QG3YBw9B8AymZkMtciGOa1DwfkV6BuXf4ljxMLq6HJV4zr7MXBQfmW3vATP+JuVeCu0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797409657; c=relaxed/relaxed;
	bh=Olr5czdtqnRtJyZy7JHxw8CICn08R8DS9bYcHJGVGYk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ug9HpJDPODjpzi+wRFqQ6Vcc6z5LFL0/dLebu8KF7OmS5lCAv4rws/GqJtgM1Y1ivFNGmAXZKDIy6uHYa3BBSf6YjCGoZljNWKJ4EigcmEQuxFogIHkEk1JSUA5wArxW5MIpfNqNf1KzBH/I3Qvchr7AYYWAdkGcnrsj0eLgyWUQQSAQvpqbkMD1fYTULhzoPBJnCEjVNjwMJ8LEYlvhJfh1TaoMxZ4wVaiCNxJLnmaKdM8mXiqlj+H+sdtvReeUPh+z3L3yiraPrfZ4C2bFGqhTPPdvjGfQhX6cAg5FsSwlOFMYAijFY9232jAOQTHC/RiAI0LOGiEZoVlii1aGWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVzAPOO+; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jirislaby@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVzAPOO+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jirislaby@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq6VK09xDz3cLQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 19:27:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E1B4448AE;
	Wed, 16 Dec 2026 08:27:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309141F0156C;
	Wed, 16 Dec 2026 08:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409654;
	bh=Olr5czdtqnRtJyZy7JHxw8CICn08R8DS9bYcHJGVGYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GVzAPOO+kV4wNyYr5E0EoRcmOq9LirzAqYvXZS0hqv2r63mE5YWJYYjWMLZUECCFI
	 DKv0EBgS4S6gA7mVCfth9Z9vCzeMf8fNWXNS7qwNE9aFK+c+l56yhei/+66tlpqeLW
	 J3CZ2tXn0l/LMelwV5MQLwP+DZJjXvF3A/9ArVcE4j7veg2O4c43XFNB3mMYDKEKj6
	 OqUr/kE+kROLRYjmrqACofM5GkJjWJVqzPCNk7J8QWXyWE2x4rMFoSkZjmJ3uV2Crr
	 7bldg6JYbAynkvV1cbFRiFRALDIiw95gGu2jnOmfBGXQuauB7BKwjP98Td1LxmAl5U
	 awj18EDg3fI1g==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 06/19] tty: hvc: use guard()s
Date: Wed, 16 Dec 2026 09:27:08 +0100
Message-ID: <caa234558531297b5fcae5106bac13a68f577505.1797409533.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797409533.git.jirislaby@kernel.org>
References: <cover.1797409533.git.jirislaby@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use guard()s and scoped_guard()s for hvc_structs_mutex, hp->lock,
hp->port.lock and console_lock. Use the tty_port_tty guard in
hvc_set_winsz() to hold the tty reference.

This simplifies the code by dropping the explicit unlocks, the flags
variables and the duplicated unlock paths in hvc_open(),
hvc_get_by_index(), hvc_close() and hvc_hangup(). In hvc_open(), the
result of the fast-path check is stored in first_open, so hvc_kick() is
still called without the port lock held. In hvc_close(), the final-close
path leaves the locked scope via break, so everything that can sleep
still runs without the port lock held.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
Cc: linuxppc-dev@lists.ozlabs.org
---
 drivers/tty/hvc/hvc_console.c | 186 +++++++++++++++-------------------
 1 file changed, 79 insertions(+), 107 deletions(-)

diff --git a/drivers/tty/hvc/hvc_console.c b/drivers/tty/hvc/hvc_console.c
index 45d090bf090e..0dd108d6e74b 100644
--- a/drivers/tty/hvc/hvc_console.c
+++ b/drivers/tty/hvc/hvc_console.c
@@ -90,24 +90,18 @@ static int last_hvc = -1;
 static struct hvc_struct *hvc_get_by_index(int index)
 {
 	struct hvc_struct *hp;
-	unsigned long flags;
 
-	mutex_lock(&hvc_structs_mutex);
+	guard(mutex)(&hvc_structs_mutex);
 
 	list_for_each_entry(hp, &hvc_structs, next) {
-		spin_lock_irqsave(&hp->lock, flags);
+		guard(spinlock_irqsave)(&hp->lock);
 		if (hp->index == index) {
 			tty_port_get(&hp->port);
-			spin_unlock_irqrestore(&hp->lock, flags);
-			mutex_unlock(&hvc_structs_mutex);
 			return hp;
 		}
-		spin_unlock_irqrestore(&hp->lock, flags);
 	}
-	hp = NULL;
-	mutex_unlock(&hvc_structs_mutex);
 
-	return hp;
+	return NULL;
 }
 
 static int __hvc_flush(const struct hv_ops *ops, uint32_t vtermno, bool wait)
@@ -249,15 +243,10 @@ console_initcall(hvc_console_init);
 static void hvc_port_destruct(struct tty_port *port)
 {
 	struct hvc_struct *hp = container_of(port, struct hvc_struct, port);
-	unsigned long flags;
 
-	mutex_lock(&hvc_structs_mutex);
-
-	spin_lock_irqsave(&hp->lock, flags);
-	list_del(&(hp->next));
-	spin_unlock_irqrestore(&hp->lock, flags);
-
-	mutex_unlock(&hvc_structs_mutex);
+	scoped_guard(mutex, &hvc_structs_mutex)
+		scoped_guard(spinlock_irqsave, &hp->lock)
+			list_del(&hp->next);
 
 	kfree(hp);
 }
@@ -347,17 +336,17 @@ static int hvc_install(struct tty_driver *driver, struct tty_struct *tty)
 static int hvc_open(struct tty_struct *tty, struct file * filp)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
+	bool first_open;
 	int rc = 0;
 
-	spin_lock_irqsave(&hp->port.lock, flags);
 	/* Check and then increment for fast path open. */
-	if (hp->port.count++ > 0) {
-		spin_unlock_irqrestore(&hp->port.lock, flags);
+	scoped_guard(spinlock_irqsave, &hp->port.lock)
+		first_open = hp->port.count++ == 0;
+
+	if (!first_open) {
 		hvc_kick();
 		return 0;
-	} /* else count == 0 */
-	spin_unlock_irqrestore(&hp->port.lock, flags);
+	}
 
 	tty_port_tty_set(&hp->port, tty);
 
@@ -389,44 +378,43 @@ static int hvc_open(struct tty_struct *tty, struct file * filp)
 static void hvc_close(struct tty_struct *tty, struct file * filp)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
 
 	if (tty_hung_up_p(filp))
 		return;
 
-	spin_lock_irqsave(&hp->port.lock, flags);
+	scoped_guard(spinlock_irqsave, &hp->port.lock) {
+		if (--hp->port.count == 0)
+			break;
 
-	if (--hp->port.count == 0) {
-		spin_unlock_irqrestore(&hp->port.lock, flags);
-		/* We are done with the tty pointer now. */
-		tty_port_tty_set(&hp->port, NULL);
+		if (hp->port.count < 0)
+			printk(KERN_ERR "hvc_close %X: oops, count is %d\n",
+			       hp->vtermno, hp->port.count);
+		return;
+	}
 
-		if (!tty_port_initialized(&hp->port))
-			return;
+	/* We are done with the tty pointer now. */
+	tty_port_tty_set(&hp->port, NULL);
 
-		if (C_HUPCL(tty))
-			if (hp->ops->dtr_rts)
-				hp->ops->dtr_rts(hp, false);
+	if (!tty_port_initialized(&hp->port))
+		return;
 
-		if (hp->ops->notifier_del)
-			hp->ops->notifier_del(hp, hp->data);
+	if (C_HUPCL(tty))
+		if (hp->ops->dtr_rts)
+			hp->ops->dtr_rts(hp, false);
 
-		/* cancel pending tty resize work */
-		cancel_work_sync(&hp->tty_resize);
+	if (hp->ops->notifier_del)
+		hp->ops->notifier_del(hp, hp->data);
 
-		/*
-		 * Chain calls chars_in_buffer() and returns immediately if
-		 * there is no buffered data otherwise sleeps on a wait queue
-		 * waking periodically to check chars_in_buffer().
-		 */
-		tty_wait_until_sent(tty, HVC_CLOSE_WAIT);
-		tty_port_set_initialized(&hp->port, false);
-	} else {
-		if (hp->port.count < 0)
-			printk(KERN_ERR "hvc_close %X: oops, count is %d\n",
-				hp->vtermno, hp->port.count);
-		spin_unlock_irqrestore(&hp->port.lock, flags);
-	}
+	/* cancel pending tty resize work */
+	cancel_work_sync(&hp->tty_resize);
+
+	/*
+	 * Chain calls chars_in_buffer() and returns immediately if
+	 * there is no buffered data otherwise sleeps on a wait queue
+	 * waking periodically to check chars_in_buffer().
+	 */
+	tty_wait_until_sent(tty, HVC_CLOSE_WAIT);
+	tty_port_set_initialized(&hp->port, false);
 }
 
 static void hvc_cleanup(struct tty_struct *tty)
@@ -439,7 +427,6 @@ static void hvc_cleanup(struct tty_struct *tty)
 static void hvc_hangup(struct tty_struct *tty)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
 
 	if (!hp)
 		return;
@@ -447,20 +434,18 @@ static void hvc_hangup(struct tty_struct *tty)
 	/* cancel pending tty resize work */
 	cancel_work_sync(&hp->tty_resize);
 
-	spin_lock_irqsave(&hp->port.lock, flags);
+	scoped_guard(spinlock_irqsave, &hp->port.lock) {
+		/*
+		 * The N_TTY line discipline has problems such that in a close vs
+		 * open->hangup case this can be called after the final close so prevent
+		 * that from happening for now.
+		 */
+		if (hp->port.count <= 0)
+			return;
 
-	/*
-	 * The N_TTY line discipline has problems such that in a close vs
-	 * open->hangup case this can be called after the final close so prevent
-	 * that from happening for now.
-	 */
-	if (hp->port.count <= 0) {
-		spin_unlock_irqrestore(&hp->port.lock, flags);
-		return;
+		hp->port.count = 0;
 	}
 
-	hp->port.count = 0;
-	spin_unlock_irqrestore(&hp->port.lock, flags);
 	tty_port_tty_set(&hp->port, NULL);
 
 	hp->n_outbuf = 0;
@@ -499,8 +484,7 @@ static int hvc_push(struct hvc_struct *hp)
 static ssize_t hvc_write(struct tty_struct *tty, const u8 *buf, size_t count)
 {
 	struct hvc_struct *hp = tty->driver_data;
-	unsigned long flags;
-	size_t rsize, written = 0;
+	size_t written = 0;
 
 	/* This write was probably executed during a tty close. */
 	if (!hp)
@@ -513,25 +497,23 @@ static ssize_t hvc_write(struct tty_struct *tty, const u8 *buf, size_t count)
 	while (count > 0) {
 		int ret = 0;
 
-		spin_lock_irqsave(&hp->lock, flags);
-
-		rsize = hp->outbuf_size - hp->n_outbuf;
+		scoped_guard(spinlock_irqsave, &hp->lock) {
+			size_t rsize = hp->outbuf_size - hp->n_outbuf;
+
+			if (rsize) {
+				if (rsize > count)
+					rsize = count;
+				memcpy(hp->outbuf + hp->n_outbuf, buf, rsize);
+				count -= rsize;
+				buf += rsize;
+				hp->n_outbuf += rsize;
+				written += rsize;
+			}
 
-		if (rsize) {
-			if (rsize > count)
-				rsize = count;
-			memcpy(hp->outbuf + hp->n_outbuf, buf, rsize);
-			count -= rsize;
-			buf += rsize;
-			hp->n_outbuf += rsize;
-			written += rsize;
+			if (hp->n_outbuf > 0)
+				ret = hvc_push(hp);
 		}
 
-		if (hp->n_outbuf > 0)
-			ret = hvc_push(hp);
-
-		spin_unlock_irqrestore(&hp->lock, flags);
-
 		if (!ret)
 			break;
 
@@ -562,23 +544,17 @@ static ssize_t hvc_write(struct tty_struct *tty, const u8 *buf, size_t count)
  */
 static void hvc_set_winsz(struct work_struct *work)
 {
-	struct hvc_struct *hp;
-	unsigned long hvc_flags;
-	struct tty_struct *tty;
+	struct hvc_struct *hp = container_of(work, struct hvc_struct, tty_resize);
 	struct winsize ws;
 
-	hp = container_of(work, struct hvc_struct, tty_resize);
+	scoped_guard(tty_port_tty, &hp->port) {
+		struct tty_struct *tty = scoped_tty();
 
-	tty = tty_port_tty_get(&hp->port);
-	if (!tty)
-		return;
+		scoped_guard(spinlock_irqsave, &hp->lock)
+			ws = hp->ws;
 
-	spin_lock_irqsave(&hp->lock, hvc_flags);
-	ws = hp->ws;
-	spin_unlock_irqrestore(&hp->lock, hvc_flags);
-
-	tty_do_resize(tty, &ws);
-	tty_kref_put(tty);
+		tty_do_resize(tty, &ws);
+	}
 }
 
 /*
@@ -799,12 +775,11 @@ static int khvcd(void *unused)
 		try_to_freeze();
 		wmb();
 		if (!cpus_are_in_xmon()) {
-			mutex_lock(&hvc_structs_mutex);
+			guard(mutex)(&hvc_structs_mutex);
 			list_for_each_entry(hp, &hvc_structs, next) {
 				poll_mask |= __hvc_poll(hp, true);
 				cond_resched();
 			}
-			mutex_unlock(&hvc_structs_mutex);
 		} else
 			poll_mask |= HVC_POLL_READ;
 		if (hvc_kicked)
@@ -976,22 +951,19 @@ EXPORT_SYMBOL_GPL(hvc_alloc);
 
 void hvc_remove(struct hvc_struct *hp)
 {
-	unsigned long flags;
 	struct tty_struct *tty;
 
 	tty = tty_port_tty_get(&hp->port);
 
-	console_lock();
-	spin_lock_irqsave(&hp->lock, flags);
-	if (hp->index < MAX_NR_HVC_CONSOLES) {
-		vtermnos[hp->index] = -1;
-		cons_ops[hp->index] = NULL;
-	}
-
-	/* Don't whack hp->irq because tty_hangup() will need to free the irq. */
+	scoped_guard(console_lock)
+		scoped_guard(spinlock_irqsave, &hp->lock) {
+			if (hp->index < MAX_NR_HVC_CONSOLES) {
+				vtermnos[hp->index] = -1;
+				cons_ops[hp->index] = NULL;
+			}
 
-	spin_unlock_irqrestore(&hp->lock, flags);
-	console_unlock();
+			/* Don't whack hp->irq because tty_hangup() will need to free the irq. */
+		}
 
 	/*
 	 * We 'put' the instance that was grabbed when the kref instance
-- 
2.56.1


