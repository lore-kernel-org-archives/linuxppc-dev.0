Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF60606A685
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNjStvO8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSY3P9Tz3bmc;
	Tue, 22 Dec 2026 06:52:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882765;
	cv=none; b=PRMpvj0VjYjwqLWCEC5KQYPavneieh+qTaAoX/2BkOAVuezETMDnbPu4wH6UfotdHfaNWfE95Hd/JTwjEicfYPEy0zaU8/gYRjQYeZVtB4redVwlPgqHCKxBFWB59s+D10DzMWATAi+378gBiel9SIxs0an/fqR/K2V9BGhSnrDoMBUXXRI1zKWkcJtBGRGFKTIFWzbd56AMvkGWV9eFbu3+62cnVmCDFm3MbDHREDTJDtjy0GmUf3wcbujmaB88GZwP/IBBxgy1EY07A4T+mGAhkmT8d0sQBLYGd//71l7rUNGEYKNWpE2GFkLd6DNExSMTsxEOlWu8RB29WQyoZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882765; c=relaxed/relaxed;
	bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=nITpj/oLfw6rS4XffVDrs7BPSL75SPvKiGK8pyMMwb+SXjqK6rlGTmmhvjHs0Xn2b2X9Et3coFU5iNvheUcs9qRvA7Vqjsay+cpiK0mkaCa/ppl2Hb6PUmy6UWFqHLIThn7CWXOIMbGAPKnFzCfleR8tItr/zmIq9w2vbh+1iLTmzdlr8+ntpQ/Ph8gPqU+69WKYBN5C3h58Gl3DdxoWcPrTKg5P78P29XDYF+wI3k57AWYQaDMaBrDRjqKwvKtdrZgLqaffsnwB28tgYoQPavGLK/K61+adN1P2uEIIIiR9woB3Sb7ZDarru0/5vXaGvs35sd9Pu7Fa4cXrfI+6FQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNjStvO8; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNjStvO8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com [IPv6:2607:f8b0:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSX6J8Vz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:44 +1100 (AEDT)
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so39440b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882763; x=1798487563; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=JNjStvO8sfBLTi1L9lu5v68mBskoe80glIA6V6vS1+20B0enFwNXGSfGtKnM8AOgUv
         Esp1JvUGipYiUY9mFCd8GS8t7APwr40BGqNInP2K5QYxsTwB02vrxn/cmEv2LWx4SWIG
         1QAJJvK6fy05bz9oJHVD31W1gjkeNeev1N5wtJHmmlCtEV9gk1U7zlaYL1ios4jVqtq9
         0NFcp+6/UnPYyKLdJTGG6gGj8TLbkLiHPLND30PiR+O0YrNMWbiqL/t1sjyboiJ0bhuw
         OuptNlWs3/B28C02Fwsz2/MY6tpm+E1ui2ZTP6Mlga8WgvlK13Xhu+iDpd62EVE1p2sX
         VR6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882763; x=1798487563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=Bk0yUB2+l1Nvaklc3ODSvuYi23g+lw385F7Z3c/PR42j5twwpWmGDyq1mv2f3BUYCH
         hqULYoJOpRvgsArid3QZcLYridQD4iwfoyCWrLSjr9MWtVUejRobcHfkmQ0++0jLAhF0
         wAA4MIGzbRDjRdtYX+koRQafMV01AIYLwVbYRFpPAGRf50JepUtIQeAC4C0vBVVHf52D
         dH3rW8+11ydSkAdzcZh5JoPwq9LIL05+c/g4VHr/ZsCTvFyzZ/O02VScUfkVHuTXP9eq
         oP69VHWwWBSOJHSMLWDF2T3QWaviMFHa7ceCc531rxwkYMqntuJ4bRH8w2O5sSclI1qJ
         MHzA==
X-Gm-Message-State: AB4q+uHBE++oFr8N51AkNJuR7PWap9lUa+IsRmJUVG0+q8KJM8nNevLk
	HjK9um/GFmbqGI/USwwPJZvVzCdyWKhetaQji7rYIziMIej74xMei0vpVsK4RA==
X-Gm-Gg: AZFdTZetB8P+y4tVzUvIHiIscZ/aLtycVtmUhnY5y9dHtyNBHS7HW4bv2MsGcaRa0kV
	564IgItYwkc7Gf7oLsxIIoz9v8POTTr5WMznBi05jqt/zNh/lUSIiiQqwV0CoVlHCyt/zxyh/N6
	nnnPXBHQTGhmtlYMEVebVnJyhPvxXO44KDBcInUZwV0ZEN1YZYhUC+HOMCSLoQbJHGvWOqNLGwI
	JqV2Tv81GiqJ3aY5r00tvUbO1FKS41oci9FERbRMcfNSLz/AEzKl4grFSncZepO8fWhXUVd3CGd
	q2IZmGDsQ8CfMurD5jte2v5nBe3Lh4Bx5kQpLZNBTXYQ1hrlTaunsghaSb6ElRabHfp823z1ZSn
	pX6iuQHrrlJnAngyumN3PD51MQ9HgGNbXaqP2bw70c4JDSZyfkFgy8YiXqcAaxKbHnOQEgorJqQ
	wksCrBhzrhk5M8J+hEDK9podnxqSulBVa+1qS6j/JtFGV+VyQaj+j1QC0//IbIJiTsPQbZH0not
	dFADydiAwcSq7p1QFMc9GKDopXSUOehgSB3VgX7gqkO/EgdekdyAribRunGydoM7mz4N/0h5eMS
	8N4KJLeEIlWhYzYe5lElZpQojayXh+4aq7n4AHYSqVqaMqRV8+bUCdzpvulwfC2QmmFgvUW9+g9
	w
X-Received: by 2002:a17:90a:e7c5:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b9b41d9a83mr5437453a91.54.1797882762512;
        Mon, 21 Dec 2026 11:52:42 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:42 -0800 (PST)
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
Subject: [RFC 06/10] pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
Date: Tue, 22 Dec 2026 01:21:16 +0530
Message-Id: <bdc541796c635abcc0769ad6f2e675993fbf6a38.1797881986.git.ritesh.list@gmail.com>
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


