Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E17606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8BFJFOY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrq73gVtz3cCM;
	Tue, 22 Dec 2026 21:25:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935107;
	cv=none; b=MreFYZlppoOeluy8J4w+tGFA7qfMshtXvg0+TVNjn6znmJ1HqYZ+0qMSi+q5jyYdDnd4nJaPQLjr42f5HuWMDfaFm6puYW48UPpQ3l9YBYq+7dI/iMG9IfbsxCn7KBj5y9wNHWB60hQf5yMtT4QpLfhxzNJOh6Tnf2l91d0qsRM8WF6uHv8ALHHNsqfQOzLVbuXNg9FMMW9YoFC6qDKPU+bCzmfauWYoQ0BBbAm5CHCs+wkKB1k2V4NfmRdVNNOmowMg6rl7WC/jns5kprxgnNCD27ZKTN6x5BlwnDHfkI88Vg293eCkZpEgmoPZJC/DsjLDqtAN1yMnnVrtX1+qiA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935107; c=relaxed/relaxed;
	bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=IFvYxn2GbSa2xTSu5KxGcjuAzvJ8+Kk0LtgZZ0Kd4IprAlEzzi3wUABKb4DmDO/J7uUd79nFAXXyczWJ6kMR5nYdM2WyZviMdJg/p3vfJVS0JiuJrAYQZOVuDyGIqYwRpwbV0gLN/URN4k7QlE1gA0WZbdW32DhdKr8Dv2mIPcdUAFFJYsRhqrS+RMOW0Dcqye6vAwy6rsbLD8chZmu9rdZ9Kt0zpT7j++RUXqmR1bGX8RRla2yksfpfXkOxDiJ3TMkAw/TYWZiorNYUJMFBWIL5HAKN+d4byVZQlwwhla7MmPaKGPFVh+qV8zm1kZ6fnnSry2EgNWifiIc5Ix52xw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8BFJFOY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8BFJFOY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com [IPv6:2607:f8b0:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrq64v6Lz3bcj
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:25:06 +1100 (AEDT)
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso12730b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935104; x=1798539904; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=S8BFJFOY7R+2WBqQYg4bhRg1O4I7qqxpjt1Pxl2B1G+jv4FbdzugrAmg43AXOh8LNu
         KbsRWNbSj8lci6m+AK6jcM3iXMw5nEx3KnzxdAMEfqKFlO1RAN7zLxFgYHxqdYxMdOHR
         3ikIl9tz20H24lTg2Q5UpWrv0mv2M4pcdJsNzM5RbsDNcXJBn7fknWglTcNKpx+u6muN
         fTUzH2l2IU+0bq8dDCeNCMQv6RZpN+n0CTxnGlWVk7BYga0Kgndf5SjvP0O+9/Czv4L/
         9KEySENo8L4UeKBD0l5JSzfI2wqNLISx5YyMOlutQNC+6RM0VVISlCR261jsAubh2kbm
         pGNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935104; x=1798539904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=mDCte6wrkiG9ruNlg+hVn6IBmZ8kJ7//qCyFxWm5xT55q7+FwKw3tvShgTFy/ITFDC
         VWNKIZmgk4oC/U3BQ8oqssWVuH28sWBrVqJCgo89BJtcbxY6HYgDUdv/jwm2c1YvKbFt
         9TJ02uV4KtrmyoalFU+WXrY0YWMNEm1FMfMA3Hn2L/msCC7IbnOhYUmqN101qFLFCgTD
         uVz5QHY6VtiBTtUeXOpfcmMzEL/NCnFzppvS4sFqlEgls5T0iKDM0XvGt50oBL+BIgQj
         xZcdGbv3oyXCnFHUaClRppxTuiogPGKtOBps2ioZREdxJzyY4FxRaVDeS3T9152mRTaj
         N5bg==
X-Gm-Message-State: AB4q+uGDSvwXK2fAV1mYuOyVbWEVYjU/XGJ5iBuVVfXjJJ+mb49OSKEs
	Tuo9uo1DR4o7PksS8Q7tYVJ5doVsNbSoVmdYNEK6B11UtblAxNriO3oqUmdkHQ==
X-Gm-Gg: AZFdTZcfVrL1yERoh4hnxZfBsWxCL1MjgXOlQpjgWDI25Lb/fj4ZHtn4FfXfAPUbxas
	eNVLGuZZvH3TZoM3RuCEMbdX3HGl7VF780TFDwiPAT7kbrMAX4nT9yEi+sulPw8vazVvE/6BQfY
	rcdbwg3SF3C0soOia/9554TRFmRSyERJRxsoq1HbQ4Pb+K9Sgnz9Br/GouPaEuFwiGkGNmQmeNd
	IsU2qZXnUpmpZ8lw8nBGSzuj2ZnSZXjSPNlPaMEdWoECLsrYRWzEFhNWgL5u6dVLMOcRVBOXXiJ
	aaUHTx5vBg1IWXe/P7wYffEIdLRZXEywtz0u9qN059BKCScbZFJWbr5sPr9RtwbhAb9hOIhzGMB
	aho33luVyL4KodAXDCWfP5R1jUGKTpp4A7cQoUKeJTrwDMW3TLYcp3/fg3ZxcJ9uZyWX86oP+pT
	DPfih6LwCmjhEzl6ZoIXGwUXGup9vpmU5OOMIjfB5Byaa+oDnMuNMl+yTv5L+cZWQBHoOxoBDTa
	cTT0O4SJFU735RFo8KSTWIQe4AsA3htLiZT54Bu44H9QK9kN1oYuWVdYZ+CXSjlpPgMoyZVcxAv
	WHyurf40iR/eq3ZoraLOO/J+a0SRrFTMSSUBoSzkcZTEwvnOCPQCkpQrwQnqDNLqIjLWSiwArdo
	B
X-Received: by 2002:a17:90b:3c83:b0:3bb:ac94:3435 with SMTP id 98e67ed59e1d1-3bbbb4404d1mr1514738a91.15.1797935104421;
        Tue, 22 Dec 2026 02:25:04 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:04 -0800 (PST)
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
Subject: [RFC v2 06/15] pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
Date: Tue, 22 Dec 2026 15:53:53 +0530
Message-Id: <9f14415bebfc72d1670bbf7ad3342325c296c6a1.1797933993.git.ritesh.list@gmail.com>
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

The hypervisor holds one payload at a time. It does not send a new event
until that payload is received. When an event comes in, the IRQ handler
sets HVPIPE_MSG_AVAILABLE in the hvpipe_status of the source, with
hvpipe_src_list_lock held. This flag is the only way for the driver to
know that a payload is waiting.

So read() should consume that event under the same lock and it should
do so before it receives the payload, because the event for the next
payload can come in as soon as the pipe is empty.

But read() clears the event only after it has received the payload. By
then the event for the next payload may already have come in, so read()
may end up clearing that one as well i.e.:
(status below means src_info->hvpipe_status)

	read()					IRQ handler
	------					-----------
	hvpipe_rtas_recv_msg()  /* payload 1 */
						/* event for payload 2 */
						status |= HVPIPE_MSG_AVAILABLE
	status &= ~HVPIPE_MSG_AVAILABLE

read() also clears the event without taking the lock. So the two
updates below can run at the same time on two CPUs and one can
overwrite the other i.e.:

	read()					IRQ handler
	------					-----------
	status &= ~HVPIPE_MSG_AVAILABLE		status |= HVPIPE_LOST_CONNECTION

In the first case payload 2 stays in the pipe and nobody knows about
it. As no new event comes in until it is received, the pipe is stuck
for all the sources. In the second case the user space is never told
that the source has gone away.

Fix this by clearing the event under the lock, before the payload is
received.

Fixes: cebdb522fd3e ("powerpc/pseries: Receive payload with ibm,receive-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 92 +++++++++++---------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 08bc6ef655fc..dc3dad5205b0 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -171,6 +171,31 @@ static struct hvpipe_source_info *hvpipe_find_source(u32 srcID)
 	return NULL;
 }
 
+/* Read and clear the event under the lock, before the payload is received */
+static u32 hvpipe_claim_event(struct hvpipe_source_info *src_info)
+{
+	u32 event = 0;
+
+	spin_lock_irq(&hvpipe_src_list_lock);
+	if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE)
+		event = HVPIPE_MSG_AVAILABLE;
+	else if (src_info->hvpipe_status & HVPIPE_LOST_CONNECTION)
+		event = HVPIPE_LOST_CONNECTION;
+	src_info->hvpipe_status &= ~event;
+	spin_unlock_irq(&hvpipe_src_list_lock);
+
+	return event;
+}
+
+/* Give back an event which read() could not deliver */
+static void hvpipe_unclaim_event(struct hvpipe_source_info *src_info, u32 event)
+{
+	spin_lock_irq(&hvpipe_src_list_lock);
+	src_info->hvpipe_status |= event;
+	wake_up(&src_info->recv_wqh);
+	spin_unlock_irq(&hvpipe_src_list_lock);
+}
+
 /*
  * This work function collects receive buffer with recv HVPIPE
  * RTAS call. Called from read()
@@ -347,16 +372,6 @@ static ssize_t papr_hvpipe_handle_read(struct file *file,
 		(size < HVPIPE_HDR_LEN))
 		return -EINVAL;
 
-	/*
-	 * Payload is not available to receive or source pipe
-	 * is not closed.
-	 */
-	if (!src_info->hvpipe_status)
-		return 0;
-
-	hdr.version = 0;
-	hdr.flags = 0;
-
 	/*
 	 * In case if the hvpipe has payload and also the
 	 * hypervisor closed the pipe to the source, retrieve
@@ -364,40 +379,35 @@ static ssize_t papr_hvpipe_handle_read(struct file *file,
 	 * then notify the userspace about the hvpipe close in
 	 * next read().
 	 */
-	if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE)
-		hdr.flags = HVPIPE_MSG_AVAILABLE;
-	else if (src_info->hvpipe_status & HVPIPE_LOST_CONNECTION)
-		hdr.flags = HVPIPE_LOST_CONNECTION;
-	else
-		/*
-		 * Should not be here without one of the above
-		 * flags set
-		 */
-		return -EIO;
+	hdr.flags = hvpipe_claim_event(src_info);
 
-	ret = copy_to_user(buf, &hdr, HVPIPE_HDR_LEN);
-	if (ret)
+	/*
+	 * Payload is not available to receive or source pipe
+	 * is not closed.
+	 */
+	if (!hdr.flags)
+		return 0;
+
+	if (copy_to_user(buf, &hdr, HVPIPE_HDR_LEN)) {
+		hvpipe_unclaim_event(src_info, hdr.flags);
 		return -EFAULT;
+	}
 
 	/*
 	 * Message event has payload, so get the payload with
-	 * recv HVPIPE RTAS.
+	 * recv HVPIPE RTAS. For a lost connection there is only
+	 * the header to return.
 	 */
 	if (hdr.flags & HVPIPE_MSG_AVAILABLE) {
 		ret = hvpipe_rtas_recv_msg(buf + HVPIPE_HDR_LEN,
 				size - HVPIPE_HDR_LEN);
 		/*
-		 * Always clear MSG_AVAILABLE once the RTAS call has drained
-		 * the message, regardless of whether copy_to_user succeeded.
-		 */
-		if (ret >= 0 || ret == -EFAULT)
-			src_info->hvpipe_status &= ~HVPIPE_MSG_AVAILABLE;
-	} else if (hdr.flags & HVPIPE_LOST_CONNECTION) {
-		/*
-		 * Hypervisor is closing the pipe for the specific
-		 * source. So notify user space.
+		 * The payload is still with the hypervisor if the RTAS call
+		 * has failed. -EFAULT means that it has been received, but
+		 * could not be copied to the user space.
 		 */
-		src_info->hvpipe_status &= ~HVPIPE_LOST_CONNECTION;
+		if (ret < 0 && ret != -EFAULT)
+			hvpipe_unclaim_event(src_info, HVPIPE_MSG_AVAILABLE);
 	}
 
 	if (ret >= 0)
@@ -450,15 +460,17 @@ static int papr_hvpipe_handle_release(struct inode *inode,
 {
 	struct hvpipe_source_info *src_info;
 	unsigned long flags;
+	bool msg_pending;
 
 	/*
-	 * Hold the lock, remove source from src_list, reset the
-	 * hvpipe status and release the lock to prevent any race
-	 * with message event IRQ.
+	 * Hold the lock, remove source from src_list and check the
+	 * hvpipe status, to prevent any race with message event IRQ.
+	 * The IRQ handler can't find the source after this.
 	 */
 	spin_lock_irqsave(&hvpipe_src_list_lock, flags);
 	src_info = file->private_data;
 	list_del(&src_info->list);
+	msg_pending = src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE;
 	file->private_data = NULL;
 	spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
 	/*
@@ -466,10 +478,8 @@ static int papr_hvpipe_handle_release(struct inode *inode,
 	 * payload, issue recv HVPIPE RTAS so that pipe will not
 	 * be blocked.
 	 */
-	if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE) {
-		src_info->hvpipe_status = 0;
+	if (msg_pending)
 		hvpipe_rtas_recv_msg(NULL, 0);
-	}
 
 	kfree(src_info);
 	return 0;
@@ -487,6 +497,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	struct hvpipe_source_info *src_info;
 	int fd;
 	unsigned long flags;
+	bool msg_pending;
 
 	src_info = kzalloc_obj(*src_info, GFP_KERNEL_ACCOUNT);
 	if (!src_info)
@@ -516,6 +527,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	if (fd < 0) {
 		spin_lock_irqsave(&hvpipe_src_list_lock, flags);
 		list_del(&src_info->list);
+		msg_pending = src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE;
 		spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
 		/*
 		 * if we fail to add FD, that means no userspace program is
@@ -524,7 +536,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 		 * global list, then let's consume it here, to unblock the
 		 * hvpipe
 		 */
-		if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE)
+		if (msg_pending)
 			hvpipe_rtas_recv_msg(NULL, 0);
 		kfree(src_info);
 		return fd;
-- 
2.39.5


