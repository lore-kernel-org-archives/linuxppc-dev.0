Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA37606A325
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 03:10:47 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfN791DBTz3cfK;
	Wed, 02 Dec 2026 14:10:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796181045;
	cv=none; b=SCA9+5uh7LB+2VGzwpkv6GkKssKr6nKiYijNpeOx37SGNiPFCmiUXLbOMH4WIQ7F+9hJ+WOH9ZYk/SFa1PKRF9HNlD8V/N4JMQl0e42dBaLH8jZVFx8hWZrl82bj/0HTkoegHRVQnFjQ+GzgJORaaHx+ATk7rfxF9Y01m3Mvr5OTGh+782X5ePN8NWjdTp2vAxt8VEaG3hVC/x2e/KX4icrF76WWbgzf2et0w9bR0YZaCGYtzx9NTDAhDcXXUyecyJnlBhoyekPYISFq2JCSRpqH4JcubX8zsjo16rO7f9n5hll2hQrahvMWaL+tdb7YOd4IQ4HqKZg5QucsUYL5gg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796181045; c=relaxed/relaxed;
	bh=d9efCsGdOY7050JpzyMiDuSmR8fgewMruUBPpp7sNj4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=AwKhSsf7kBJGVha/aUc0rVzzxqXwPMPKI9sqG7sL72EH9kodp31uftBxqsc9WB/LKs0P8G9lXhaAodaQKkk4QpXxzXg1hlLWpFeW9TNVjhS5O7wWxrVACf6d2609GX/PrGnIRtnMUsDvfZa07dIkuRX8kTS2ScvlLTF/j1C8zi3uZ7am1ow/65JEyGalHvXjxZ+MC+82dq3o4MxsH4TBIWSQx5nsNbW9S7WTOVxpDueSdvHfSMl8Y3huXFcZ+8F6WIBnNeM93Xtz7ZiUtF4J5ix83pxdWgQKpcz9nwBICBcDEjOIehOV6oKqIYEHjVXHYZ7qbi+EDmlIpZsDa3W8mA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn; spf=pass (client-ip=162.243.164.118; helo=zg8tmtyylji0my4xnjqumte4.icoremail.net; envelope-from=xuhx@hust.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=hust.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=hust.edu.cn (client-ip=162.243.164.118; helo=zg8tmtyylji0my4xnjqumte4.icoremail.net; envelope-from=xuhx@hust.edu.cn; receiver=lists.ozlabs.org)
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfN7704pSz3cdD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:10:40 +1100 (AEDT)
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDGDM7Oiw9roWE4AA--.7537S2;
	Wed, 02 Dec 2026 11:09:02 +0800 (CST)
Received: from [222.20.126.109] (unknown [222.20.126.109])
	by gateway (Coremail) with SMTP id _____wA32zwhiw9rhI04AA--.32988S7;
	Wed, 02 Dec 2026 11:08:56 +0800 (CST)
From: Hanxiang Xu <xuhx@hust.edu.cn>
To: Johannes Berg <johannes@sipsolutions.net>, Takashi Iwai <tiwai@suse.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: aoa: i2sbus: serialize codec_list and pcm check-and-free sequences
Date: Tue, 02 Dec 2026 10:35:00 +0800
Message-ID: <20261202103500.6-1-xuhx@hust.edu.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMDGDM7Oiw9roWE4AA--.7537S2
Authentication-Results: app1; spf=neutral smtp.mail=xuhx@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxuF13JrWfWr1UKry5Ar43ZFb_yoW5XrWrp3
	9Yga45JryDJ3WxZ3Z3XF1Uuan5Wry8J3WUW347G3Z8Kr48CrW8Was0y34jyFn3CrW0ka1q
	va4YqFWxJr45uaDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Cb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4
	CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8C
	rVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx
	0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bcwZcUUUUU=
X-CM-SenderInfo: bgsqjkayqyjmo6kx23oohg3hdfq/
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i2sbus_detach_codec() manipulates dev->codec_list without any lock
and ends in an unlocked check-then-free:
"if (list_empty(&dev->codec_list) && dev->pcm)
snd_device_free(dev->pcm->card, dev->pcm)".  The callers hold device
locks that do not serialize against each other: codec drivers detach
from i2c driver context (each holding its own i2c client lock) while
bus removal runs from soundbus/macio context, and a bus can host two
codecs (MAX_CODECS_PER_BUS).  Two concurrent codec detaches therefore
both pass the dev->pcm check before either clears it and both run
snd_device_free() on the same pcm, double-freeing it (the second call
also walks card->devices while the first is freeing the snd_device
wrapper).

Serialize attach/detach with a mutex and claim dev->pcm before
calling snd_device_free() so a concurrent detach cannot re-enter the
free.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
---
 sound/aoa/soundbus/i2sbus/pcm.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/sound/aoa/soundbus/i2sbus/pcm.c b/sound/aoa/soundbus/i2sbus/pcm.c
index 63004ece94f9333eaacdeb9ed2fb7298743d2e45..3fbc34a247988d7a0de7edb7dcd16b266880653d 100644
@@ -862,6 +862,8 @@
 	struct i2sbus_dev *i2sdev = soundbus_dev_to_i2sbus_dev(dev);
 	struct codec_info_item *cii;
 
+	guard(mutex)(&i2sbus_pcm_mutex);
+
 	if (!dev->pcmname || dev->pcmid == -1) {
 		printk(KERN_ERR "i2sbus: pcm name and id must be set!\n");
 		return -EINVAL;
@@ -1018,10 +1020,18 @@ static void i2sbus_private_free(struct snd_pcm *pcm)
 	return err;
 }
 
+/*
+ * codec attach/detach (i2c driver context) and bus removal
+ * (soundbus/macio context) hold different device locks; serialize the
+ * codec_list and dev->pcm sequences between them.
+ */
+static DEFINE_MUTEX(i2sbus_pcm_mutex);
+
 void i2sbus_detach_codec(struct soundbus_dev *dev, void *data)
 {
 	struct codec_info_item *cii = NULL, *i;
 
+	guard(mutex)(&i2sbus_pcm_mutex);
 	list_for_each_entry(i, &dev->codec_list, list) {
 		if (i->codec_data == data) {
 			cii = i;
@@ -1035,7 +1045,13 @@ void i2sbus_detach_codec(struct soundbus_dev *dev, void *data)
 	}
 	/* no more codecs, but still a pcm? */
 	if (list_empty(&dev->codec_list) && dev->pcm) {
+		struct snd_pcm *pcm = dev->pcm;
+		struct snd_card *card = pcm->card;
+
+		/* claim before freeing: a concurrent detach_codec() must not
+		 * re-enter snd_device_free() on the same pcm */
+		dev->pcm = NULL;
 		/* the actual cleanup is done by the callback above! */
-		snd_device_free(dev->pcm->card, dev->pcm);
-	}
-}
+		snd_device_free(card, pcm);
+	}
+}
-- 
2.43.0


